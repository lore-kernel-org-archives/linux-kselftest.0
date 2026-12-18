Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614209;
	b=lmFvty7ab8VZQtb9VmJxc9DlhacFLpBG8YAiIIrwR4A+IHk3T4Lz4OeObKVpwrc9TCaB
	 6x0NGk4CIBCY7HkdHWQla0YTK7ecEc2VC6284SIblSOpf0yE0mEBWUrmbJOzdXTsBdLWE
	 2W4RimRQVqHokJ3EcdtJ+wKTl6yklsTX5nb6xSyABcOxV9YbBXeAHIlHbxfB7VT7+5gar
	 ZkIPEzjpnP5phSITtKPjSeIZQw3lQamXYhi33Qc2qoEDYnhMp3OMNz0wWACmfRSYl2cO2
	 7V+k6FV441uCpOnjlQuQ8J2qV4XPfOFnp3Ut0oiHJ2XIi13BJwOtzLRwuyhUOyPlBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PHyWiWmNT1k2KZz23GNxuZR94k4Y4on+lP/AHLlYqhQ=;
	b=phtAYktTJmKMJwzYTNrRDCh+SNcsddUEvM+s+KLRR8MOU6WpKdFvBC4yzAJ/LosX1IFl
	 ntYzAHktaNMSqF4dSVnm4LbeuKNXI/keUJ61UD1YeCyJQkkHggKfoTiOsS4tl41gmQq+p
	 3POmhTQap1Hz+0RODtUJ3PwIU0wEuDCl0Pd2Kp6hQAzEkZDkhIw1h1dDUsa3FtkTS4egj
	 9Xc0QsOtpzgmagxgzOz0TlXJv6vlNbHLYgtKHAB3AIsofI+zGgchoDx3fbUyuJIK1SDxp
	 UL6D4TP14+VfiZ33qcOS4Q4D6AUB5dbGX26WGJTScFL39nRt33t6R0Qi/qMVQKn+A6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Yn5w8fRZ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78B4606A693;
	Fri, 18 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78B4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Yn5w8fRZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614207;
	bh=PHyWiWmNT1k2KZz23GNxuZR94k4Y4on+lP/AHLlYqhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Yn5w8fRZcMZtyyPhylJZ+6zthJA/59h+PbuCzhGAfPCZnVpDL/ALrseLuYbe2B4C9
	 oiR3Im3EPhwNDImzQ8B1a6rCnBcPPtuH+5VKri+O1CQpraOZG63S6ku93GbJ/jxYDG
	 4FOQhNMqtJ8RphQnKVM9jQB9iy5CJ7zSvIRgxjsOJpGYl15TEMs5ztiGd+C9NOhXUm
	 ddrZtcYoFqHrPgtmO9LQnVRxa/Bbz1dv3XtLmjAmqLzAs3J+lBDbbX8t4t3DBtVk8N
	 XbGZIB3HEyhGzxqYVw7kiA1oOEc3qjayi9TYciatw0DlQTorJCak1ATUG87IgayKMZ
	 GnDBIwj4TF1jA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7z0QCnzhty;
	Fri, 18 Dec 2026 12:16:47 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v17 11/51] selftests/sched: Skip the hotplug cases of deadline_bw_test under sched_ext
Date: Fri, 18 Dec 2026 12:16:03 -0500
Message-ID: <3e2d0be881acf42ffbfa908bfbec70c1214921a4.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

The hotplug cases of deadline_bw_test take a CPU offline, or try to.
A CPU offline ends a sched_ext scheduler that has no
ops.cpu_offline(). hotplug_server skips under sched_ext, so that the
test does not end the user's scheduler. But it only checks for a
scheduler that runs all fair tasks. Its CPU offline would still end a
scheduler that runs only some of them. This was found by reading.

Even a scheduler which is loaded again after the offline skews the
counts of the hotplug cases. scx_simple is one: the kernel ends it at
the offline, and the scx_simple loader loads it again. While a
sched_ext scheduler is being enabled or disabled, the root domain
counts two servers for each CPU: its fair server and its ext server.
So fewer deadline tasks fit. The patch "selftests/sched: Test the root
domain rebuild in deadline_bw_test" adds more hotplug cases later in
this series. That patch was run with scx_simple loaded, but without
this one. Two of its cases then measured the free bandwidth in such a
window, and failed.

Fix this by skipping all the hotplug cases while any sched_ext
scheduler is loaded. The test cannot tell which callbacks the
scheduler has. hotplug_server then no longer needs its own check.

With the series, every case passed or skipped with scx_simple loaded,
and scx_simple was still enabled at the end. scx_simple runs all fair
tasks, so this run does not test a scheduler that runs only some.

Fixes: 1b3e8ffb2f84 ("selftests/sched: Add a test of SCHED_DEADLINE bandwidth accounting")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index e76ae748393a..f8685434e83e 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -33,7 +33,8 @@
  * accounting, which clears what an earlier case left.
  *
  * The cases of hp_cases[] run after them, without P. They take CPUs
- * offline. The test skips them if no CPU can go offline.
+ * offline. The test skips them if no CPU can go offline, or while a
+ * sched_ext scheduler is loaded.
  *
  * The server cases change the fair server of a CPU through debugfs, and
  * the test then puts it back.
@@ -4500,6 +4501,15 @@ static int reclaim_switched(void)
 static const char *server_dir = "/sys/kernel/debug/sched/fair_server";
 static uint64_t *server_found;	/* each server's runtime and period */
 
+/* Return 1 if a sched_ext scheduler is loaded, or 0. */
+static int ext_loaded(void)
+{
+	char buf[16];
+
+	return !read_file("/sys/kernel/sched_ext/state", buf, sizeof(buf)) &&
+	       strncmp(buf, "disabled", 8);
+}
+
 /* Return 1 if a sched_ext scheduler runs all fair tasks, or 0. */
 static int ext_switched_all(void)
 {
@@ -5388,10 +5398,6 @@ static int hotplug_server(void)
 {
 	int base, off10, off30;
 
-	if (ext_switched_all()) {
-		ksft_print_msg("a hotplug can end the sched_ext scheduler\n");
-		return KSFT_SKIP;
-	}
 	if (server_set(hp_cpu, SERVER_RUNTIME, SERVER_PERIOD)) {
 		ksft_print_msg("the fair server of CPU %d cannot be set\n", hp_cpu);
 		return KSFT_SKIP;
@@ -6130,7 +6136,7 @@ int main(void)
 {
 	char buf[64];
 	cpu_set_t set;
-	int i;
+	int i, ext;
 
 	ksft_print_header();
 	if (geteuid())
@@ -6167,11 +6173,18 @@ int main(void)
 	server_init();
 	run_p_cases();
 
-	for (i = 1; i < ncpus && hp_cpu < 0; i++) {
+	/*
+	 * A CPU offline can end a sched_ext scheduler, whether it runs all
+	 * fair tasks or not. Leave the user's scheduler running.
+	 */
+	ext = ext_loaded();
+	for (i = 1; i < ncpus && hp_cpu < 0 && !ext; i++) {
 		if (cpu_hotpluggable(top_cpu(i)))
 			hp_cpu = top_cpu(i);
 	}
-	if (hp_cpu < 0)
+	if (ext)
+		ksft_print_msg("a hotplug can end sched_ext: hotplug cases skipped\n");
+	else if (hp_cpu < 0)
 		ksft_print_msg("no CPU hotplug: hotplug cases skipped\n");
 	for (i = 0; i < N_HP_CASES; i++) {
 		if (hp_cpu < 0) {
-- 
2.47.3

