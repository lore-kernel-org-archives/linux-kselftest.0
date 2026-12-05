Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481278;
	b=e+NkzzMxBLwHnDu8X/wmH5ub3TQPXc1UbpY5LKFouZeFm/MTRgjCE913rv734s4AbU6i
	 k91WO9qidRRdOTS5nqxFplE+6ifcpR+JehGdFLUaG+VhmBwU5bYfKDsJoLdeMo4l/b0zO
	 TjX+c/E62eUkK6mzzN5MVGdjMBIWYdqLq2COILAUiJnI6kQ2IO/nM0sUG27KGhJcqA5Ef
	 S6IHhJO3mm+EMr4JcIbNzrV7kR6b4lSB3995GLEEv/Utn6VsYuF2gWgnS2k6sQKXWxcX0
	 +hEhB6UrEmekKsEjkEd8JIe/QuJo6V6rR6ZUWCRUzO/IO/VRkXXvtQNg+arqMEZzmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481278;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H+IdhcJ+8iObqpYawrgSKHnZlc5lGzgXF75Qdqq7uDg=;
	b=Krk03T0YDItcX3TUIreSPr6zVO8KsEayslii2yqZk37T8eAMrPv44sk+ZamMPQKIJD6s
	 eNGq2N3Zq8JSxpqTXjwaLoZCVzvQF8ocu7zg5/DuiwfhP+19cV89HFCIbdZDR185dSeF/
	 Nizo3AvwwBEfqUZKKRAvQXOKs8xx2ysPblYWvLtKb6L3EDFLhYVSjVXG3JeeR4kou0g+2
	 JLcOjUdUmiNaB1yq1KrsoGFgi1YV1pSWy5RJOofgAJxbPurXVN70khNq2uJlQmLvwAuMJ
	 zsUHP7NAM2/wcL9U9zcjZzT33UbGMElsUXcP9ufMJDkZmJPOwvR3y91Pq8GxH1tRwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Cu+s8pSE;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E82C606A695;
	Sat,  5 Dec 2026 14:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E82C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=Cu+s8pSE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796481274;
	bh=DCj4zXyFsJ+uKZbRwBWThMfs+PBrkFvhRuxAEV/mr1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Cu+s8pSEn+Pn2s3KVBPp6GlepdXUwisP9PjuZYe0C87WItKpnYAulV3bvU1JV/3bo
	 hUpOUz1H1gMkq9Upvt50NLoVxGKwcJ11f51xsq3e22V+ED4wkNVQ2R2sSTziQ492UU
	 1HbG5pdlY1AsEXQEvUmEbLS9a36Q497pqCtWyKXk=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 05 Dec 2026 15:34:32 +0100
Subject: [PATCH 5/5] selftests: vDSO: vdso_test_correctness: Add tests for
 clock_getres()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-vdso-selftests-alarmtimer-v1-5-da2313f7e6b3@weissschuh.net>
References: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
In-Reply-To: <20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net>
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796481273; l=6091;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=DCj4zXyFsJ+uKZbRwBWThMfs+PBrkFvhRuxAEV/mr1w=;
 b=LU2yL5NGji89DJXt1MHculyZZ/FCmdGalIhbXaIYSO3RBQLjcU0EwJF9bBMxFLF+ipTZ3HD56
 0rhqQq6fAreC3CIXmuJHrKnCv0uofk1lS4Upw17sQelygrIdnjpInFD
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

Make sure that both the system call and the vDSO path return the same
errors or values.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 .../testing/selftests/vDSO/vdso_test_correctness.c | 120 +++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/tools/testing/selftests/vDSO/vdso_test_correctness.c b/tools/testing/selftests/vDSO/vdso_test_correctness.c
index 5c5a07dd1128..93272c7a0fac 100644
--- a/tools/testing/selftests/vDSO/vdso_test_correctness.c
+++ b/tools/testing/selftests/vDSO/vdso_test_correctness.c
@@ -31,6 +31,10 @@ static const char **name;
 #define __NR_clock_gettime64	403
 #endif
 
+#ifndef __NR_clock_getres_time64
+#define __NR_clock_getres_time64	406
+#endif
+
 #ifndef __kernel_timespec
 struct __kernel_timespec {
 	long long	tv_sec;
@@ -46,10 +50,12 @@ int nerrs = 0;
 typedef int (*vgettime_t)(clockid_t, struct timespec *);
 
 vgettime_t vdso_clock_gettime;
+vgettime_t vdso_clock_getres;
 
 typedef int (*vgettime64_t)(clockid_t, struct __kernel_timespec *);
 
 vgettime64_t vdso_clock_gettime64;
+vgettime64_t vdso_clock_getres_time64;
 
 typedef long (*vgtod_t)(struct timeval *tv, struct timezone *tz);
 
@@ -127,10 +133,18 @@ static void fill_function_pointers(void)
 	if (!vdso_clock_gettime)
 		printf("Warning: failed to find clock_gettime in vDSO\n");
 
+	vdso_clock_getres = (vgettime_t)vdso_sym(version, name[3]);
+	if (!vdso_clock_getres)
+		printf("Warning: failed to find clock_getres in vDSO\n");
+
 #if defined(VDSO_32BIT)
 	vdso_clock_gettime64 = (vgettime64_t)vdso_sym(version, name[5]);
 	if (!vdso_clock_gettime64)
 		printf("Warning: failed to find clock_gettime64 in vDSO\n");
+
+	vdso_clock_getres_time64 = (vgettime64_t)vdso_sym(version, name[7]);
+	if (!vdso_clock_getres_time64)
+		printf("Warning: failed to find clock_getres_time64 in vDSO\n");
 #endif
 
 	vdso_gettimeofday = (vgtod_t)vdso_sym(version, name[0]);
@@ -154,11 +168,21 @@ static inline int sys_clock_gettime(clockid_t id, struct timespec *ts)
 	return syscall(__NR_clock_gettime, id, ts);
 }
 
+static inline int sys_clock_getres(clockid_t id, struct timespec *ts)
+{
+	return syscall(__NR_clock_getres, id, ts);
+}
+
 static inline int sys_clock_gettime64(clockid_t id, struct __kernel_timespec *ts)
 {
 	return syscall(__NR_clock_gettime64, id, ts);
 }
 
+static inline int sys_clock_getres_time64(clockid_t id, struct __kernel_timespec *ts)
+{
+	return syscall(__NR_clock_getres_time64, id, ts);
+}
+
 static inline int sys_gettimeofday(struct timeval *tv, struct timezone *tz)
 {
 	return syscall(__NR_gettimeofday, tv, tz);
@@ -328,6 +352,53 @@ static void test_clock_gettime(void)
 	test_one_clock_gettime(INT_MAX, "invalid");
 }
 
+static void test_one_clock_getres(int clock, const char *name)
+{
+	struct timespec vdso, sys;
+	int vdso_ret, sys_ret;
+
+	printf("[RUN]\tTesting clock_getres for clock %s (%d)...\n", name, clock);
+
+	vdso_ret = VDSO_CALL(vdso_clock_getres, 2, clock, &vdso);
+	sys_ret = sys_clock_getres(clock, &sys);
+
+	if (sys_ret)
+		sys_ret = -errno;
+
+	if (vdso_ret != sys_ret) {
+		printf("[FAIL]\tInconsistent return values: vdso=%d sys=%d\n",
+		       vdso_ret, sys_ret);
+		nerrs++;
+		return;
+	}
+
+	if (vdso_ret == 0 && (sys.tv_sec != vdso.tv_sec || sys.tv_nsec != vdso.tv_nsec)) {
+		printf("[FAIL]\tInconsistent resolution: vdso=%llu.%09ld sys=%llu.%09ld\n",
+		       (unsigned long long)vdso.tv_sec, vdso.tv_nsec,
+		       (unsigned long long)sys.tv_sec, sys.tv_nsec);
+		nerrs++;
+		return;
+	}
+
+	printf("[OK]\tTest Passed.\n");
+}
+
+static void test_clock_getres(void)
+{
+	if (!vdso_clock_getres) {
+		printf("[SKIP]\tNo vDSO, so skipping clock_getres() tests\n");
+		return;
+	}
+
+	for (int clock = 0; clock < ARRAY_SIZE(clocknames); clock++)
+		test_one_clock_getres(clock, clocknames[clock]);
+
+	/* Also test some invalid clock ids */
+	test_one_clock_getres(-1, "invalid");
+	test_one_clock_getres(INT_MIN, "invalid");
+	test_one_clock_getres(INT_MAX, "invalid");
+}
+
 static void test_one_clock_gettime64(int clock, const char *name)
 {
 	struct __kernel_timespec start, vdso, end;
@@ -390,6 +461,53 @@ static void test_clock_gettime64(void)
 	test_one_clock_gettime64(INT_MAX, "invalid");
 }
 
+static void test_one_clock_getres_time64(int clock, const char *name)
+{
+	struct __kernel_timespec vdso, sys;
+	int vdso_ret, sys_ret;
+
+	printf("[RUN]\tTesting clock_getres_time64 for clock %s (%d)...\n", name, clock);
+
+	vdso_ret = VDSO_CALL(vdso_clock_getres_time64, 2, clock, &vdso);
+	sys_ret = sys_clock_getres_time64(clock, &sys);
+
+	if (sys_ret)
+		sys_ret = -errno;
+
+	if (vdso_ret != sys_ret) {
+		printf("[FAIL]\tInconsistent return values: vdso=%d sys=%d\n",
+		       vdso_ret, sys_ret);
+		nerrs++;
+		return;
+	}
+
+	if (vdso_ret == 0 && (sys.tv_sec != vdso.tv_sec || sys.tv_nsec != vdso.tv_nsec)) {
+		printf("[FAIL]\tInconsistent resolution: vdso=%llu.%09lld sys=%llu.%09lld\n",
+		       (unsigned long long)vdso.tv_sec, vdso.tv_nsec,
+		       (unsigned long long)sys.tv_sec, sys.tv_nsec);
+		nerrs++;
+		return;
+	}
+
+	printf("[OK]\tTest Passed.\n");
+}
+
+static void test_clock_getres_time64(void)
+{
+	if (!vdso_clock_getres_time64) {
+		printf("[SKIP]\tNo vDSO, so skipping clock_getres_time64() tests\n");
+		return;
+	}
+
+	for (int clock = 0; clock < ARRAY_SIZE(clocknames); clock++)
+		test_one_clock_getres_time64(clock, clocknames[clock]);
+
+	/* Also test some invalid clock ids */
+	test_one_clock_getres_time64(-1, "invalid");
+	test_one_clock_getres_time64(INT_MIN, "invalid");
+	test_one_clock_getres_time64(INT_MAX, "invalid");
+}
+
 static void test_gettimeofday(void)
 {
 	struct timeval start, vdso, end;
@@ -495,7 +613,9 @@ int main(int argc, char **argv)
 	fill_function_pointers();
 
 	test_clock_gettime();
+	test_clock_getres();
 	test_clock_gettime64();
+	test_clock_getres_time64();
 	test_gettimeofday();
 	test_time();
 

-- 
2.56.1

