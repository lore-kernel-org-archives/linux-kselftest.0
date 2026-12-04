Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423198;
	b=h9oECBcqXgJCwko1Zqk3Uj6xTBdvaohzODSaXZIfBIY5pP2OesWjaphm4IUkdzufCLG8
	 o6U6gRUGa/CPF804TJcraQOdrAY3ONhWZqTAafQjZCrydpY6CaSQ1xdo9UOU7bMWTTcBo
	 qSlFZWzZPoZ1woW4tVSklt8KZNVgvZABhH1VeMkmN2Y1KX0GczglME59uokDrucsFuTGh
	 IA7AbXEvuOpK5aSuQyp+cNwEiOiPITP0u+xKd0cPHrEiu3chLIloimCGv2rHZuqX3/9k3
	 H7FoBw5V3fX34PYveZX8xnkzRZ4ms1d+FpePpLrXDQz0IjRBQ/TZpIHjyC0OJenntgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
	b=AcFt0b1QE0Zr7fMxxOPIyCJ/aqW6mgFcyiIg3OWYB3x37YhukbmyvQUrJRs9DD3GJM1p
	 1tWMjgKZJXPTRzo4Q422q70Kr4DwyFw1//frD+oSyW9+4vEN3s8NPRSQAI1lYDgtysJ+b
	 JqQgaa4SO2rYD9/LgZnAq1zQYQaXUWqox7JNMmw3z2EAlfd7Rokd9ZvcFJD0oZM2U/uQj
	 n7Rp9rDXCJMMGMc14+XuhaTkbwLBoxi96UkG07IeUn4tMMhX9+tmu5B23c7edScN9ynk/
	 Gl8+YlMhohZdLIyIrvpPdNNIiDOeDtBGmpclYeZZjjHhSyo2wOIKPLC384Rlb6CDqhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SjFYWO;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EC1606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EC1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1SjFYWO
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso10273375ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423196; x=1797027996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
        b=P1SjFYWOZf227TdD0aM68tVhHLWkllYxXWdQXNi0DTbE/3WVNQ8PAsFjHTJ4mUM+6A
         HY6QUYj9N3jMkdph09eh11f5pbiJTgpOIvqUFJ07fm4k2kbNckYwcHoZq5Df24yh9q2i
         Gc/2hBpgDA48AIQEOAbR8f6f4yPvQ63aK3wdUPHFojW3AhVN6/XrPfyMk4dBaSSlF+Dk
         4cP3tIc7QxaNbizsAvSR7l0faW53sgpvA5caORqpXiN4jp9+KQOopSucXCl+EjbjRH5m
         YozL9euQqzf3nCdSlMhIF84E72p8AzvaaqAVWkJ1oiEHCBytTOa+wUTFxlPNIzGdwF3c
         OkxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423196; x=1797027996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
        b=oJM9J8mz4drNZKrVsJqfUhrZuTYzR+dRdOjixhBrTH1poLnKQLtZ1ajdcdO0q8Nlit
         eUlY2IpCF1hHs0pE0fKmniTFH9a6bEdvP4I9Y73IkA4+5K3hD/I8uICGNz5ZjYGqOy6D
         LwgaBpUhZcdq/tCR//mFLEU7MbIAu/pOTn8BZKeIobociaTyr0tDxyJVfTV1aWr+xobY
         zeT11lGcCvWYasRJJ0Sp/GOPnhO6TW7yEnxM0edTXvntKdzlO3amyNGCrzFnTDj+ahUk
         DMeFbFJf1A0dKBzNy8Z1igjiVr5gnHCz83cyYfDGES2l7+PLvzwA0N9mkj+qjq3cXCMP
         ZoGA==
X-Forwarded-Encrypted: i=1; AL+hErH14gVeYSulNZ1znMGCCSb9L/kFQqDvnoRaN1dwTpNrznYer1Z40RGPxOk/aH9eIi10YIxjEIngIyNFm9s/yCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Wyctx+RHFLNxYO6NLR+FWqpSuTz2pALsr3QobyurIYhGc1WO
	iWYJtIYJjut0ztgMd2v0uutgPC6YjS0G7TFT0nJOp8451gwlKCsF9oSq
X-Gm-Gg: AZFdTZc36leR8XvJ2BZ5XUC7ACU1I/ase5fDK6sUgSYgjgSeHIHaJIgp4mBHl9mOTQs
	avczNd2UCwE/LHVeqp2UIWE4K/GqcLTei5h95pBI4oDbG36jJdVYgdZpetKcRoW5bpwt7O53I2Z
	/3PPMtAk1HHFAVu3NLttVpZdKeAVrXW4SB2Nmv2h5CVGLYMqW00NVT9IwaHzSRpd8Hy6j6NAQJS
	7AujOv7RVVLfEYpIzcip6r+S51RSqiE2Ed0vt6LmO4OAA3eLz8kqNdDUPgxtcL8tVE5Pg3oP0yg
	hG45pcitoh85r9nxloozY+fDs+IlEQDu8frbioYh0rChErzUdSUfFC/4QZJrivGfjN292vChp5q
	OfJqUBEXPd7xRudxVmUU0RzmF2jahdVYvL7AmuEn22btqHtw7PrM1IXGkuZ3g0G5BHQ8dTWkdgv
	QYdqJxpHczCipyYFHxCjS44579aOv4t6Bs9w/Mwtc5SfyrtZUnwbuMVz6eiJ/XZ9WSIwWOAMwkj
	PyEacK9ZfiYNr9ckFTVEeplygstxERyj+jlnovwGPZFfDt3j6sire8aBXXvh6x1qjpxPVJpOnC+
	o5FllokwsAkmfanJR6H4ebpFjoQcXLlpl4QlSdtD5e2Gqm0If6UkSLIwBUypyZ6UgRY6NNYkHPH
	FHgvPixjXihLFGVsQmQ==
X-Received: by 2002:a17:903:468c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f1ba16ba99mr30351375ad.14.1796423196271;
        Fri, 04 Dec 2026 14:26:36 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab99:318a:7328:f8e2:460d:b383])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da70sm18858125ad.5.2026.12.04.14.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:26:35 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: nphamcs@gmail.com
Cc: hannes@cmpxchg.org,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
Date: Sat,  5 Dec 2026 03:56:23 +0530
Message-ID: <20261204222623.50735-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 .../selftests/cachestat/test_cachestat.c      | 101 +++++++++++++++---
 1 file changed, 89 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/cachestat/test_cachestat.c b/tools/testing/selftests/cachestat/test_cachestat.c
index 542cd09cb443..c7aa58bdcf7a 100644
--- a/tools/testing/selftests/cachestat/test_cachestat.c
+++ b/tools/testing/selftests/cachestat/test_cachestat.c
@@ -18,7 +18,7 @@
 
 #include "kselftest.h"
 
-#define NR_TESTS	9
+#define NR_TESTS	12
 
 static const char * const dev_files[] = {
 	"/dev/zero", "/dev/null", "/dev/urandom",
@@ -121,8 +121,8 @@ static bool is_on_tmpfs(int fd)
  * pages.
  */
 static int test_cachestat(const char *filename, bool write_random, bool create,
-			  bool test_fsync, unsigned long num_pages,
-			  int open_flags, mode_t open_mode)
+			  bool test_fsync, bool allow_eperm,
+			  unsigned long num_pages, int open_flags, mode_t open_mode)
 {
 	size_t PS = sysconf(_SC_PAGESIZE);
 	int filesize = num_pages * PS;
@@ -154,10 +154,14 @@ static int test_cachestat(const char *filename, bool write_random, bool create,
 	ksft_print_msg("Cachestat call returned %ld\n", syscall_ret);
 
 	if (syscall_ret) {
-		ksft_print_msg("Cachestat returned non-zero.\n");
-		ret = KSFT_FAIL;
-		goto out1;
-
+		if (allow_eperm && errno == EPERM) {
+			ksft_print_msg("Cachestat denied by permission check.\n");
+		} else {
+			ksft_print_msg("Cachestat returned non-zero: %s.\n",
+				       strerror(errno));
+			ret = KSFT_FAIL;
+			goto out1;
+		}
 	} else {
 		print_cachestat(&cs);
 
@@ -206,6 +210,60 @@ static int test_cachestat(const char *filename, bool write_random, bool create,
 out:
 	return ret;
 }
+
+/*
+ * Check that cachestat() accounts for the pages intersecting a byte range.
+ */
+static bool check_cachestat_range(int fd, size_t off, size_t len,
+				  unsigned long expected_pages)
+{
+	struct cachestat_range range = { off, len };
+	struct cachestat cs;
+
+	if (syscall(__NR_cachestat, fd, &range, &cs, 0)) {
+		ksft_print_msg("Cachestat range query failed: %s.\n",
+			       strerror(errno));
+		return false;
+	}
+
+	if (cs.nr_cache + cs.nr_evicted != expected_pages) {
+		ksft_print_msg("Expected %lu pages, got %llu cached and %llu evicted.\n",
+			       expected_pages, cs.nr_cache, cs.nr_evicted);
+		return false;
+	}
+
+	return true;
+}
+
+static int test_cachestat_ranges(void)
+{
+	size_t ps = sysconf(_SC_PAGESIZE);
+	int fd, ret = 0;
+
+	fd = open("tmpfilecachestat-range",
+		  O_CREAT | O_RDWR | O_TRUNC, 0600);
+	if (fd < 0) {
+		ksft_print_msg("Unable to create range test file.\n");
+		return 0;
+	}
+
+	if (!write_exactly(fd, 4 * ps)) {
+		ksft_print_msg("Unable to populate range test file.\n");
+		goto out;
+	}
+
+	if (check_cachestat_range(fd, ps - 1, 2, 2))
+		ret |= 1;
+
+	if (check_cachestat_range(fd, ps, 0, 3))
+		ret |= 2;
+
+out:
+	close(fd);
+	unlink("tmpfilecachestat-range");
+	return ret;
+}
+
 const char *file_type_str(enum file_type type)
 {
 	switch (type) {
@@ -317,9 +375,9 @@ int main(void)
 	for (int i = 0; i < 5; i++) {
 		const char *dev_filename = dev_files[i];
 
-		if (test_cachestat(dev_filename, false, false, false,
-			4, O_RDONLY, 0400) == KSFT_PASS)
-			ksft_test_result_pass("cachestat works with %s\n", dev_filename);
+		if (test_cachestat(dev_filename, false, false, false, i >= 3,
+				   4, O_RDONLY, 0400) == KSFT_PASS)
+			ksft_test_result_pass("cachestat handles %s\n", dev_filename);
 		else {
 			ksft_test_result_fail("cachestat fails with %s\n", dev_filename);
 			ret = 1;
@@ -327,7 +385,7 @@ int main(void)
 	}
 
 	if (test_cachestat("tmpfilecachestat", true, true,
-		false, 4, O_CREAT | O_RDWR, 0600) == KSFT_PASS)
+		false, false, 4, O_CREAT | O_RDWR, 0600) == KSFT_PASS)
 		ksft_test_result_pass("cachestat works with a normal file\n");
 	else {
 		ksft_test_result_fail("cachestat fails with normal file\n");
@@ -335,7 +393,7 @@ int main(void)
 	}
 
 	switch (test_cachestat("tmpfilecachestat", true, true,
-		true, 4, O_CREAT | O_RDWR, 0600)) {
+		true, false, 4, O_CREAT | O_RDWR, 0600)) {
 	case KSFT_FAIL:
 		ksft_test_result_fail("cachestat fsync fails with normal file\n");
 		ret = KSFT_FAIL;
@@ -361,5 +419,24 @@ int main(void)
 		ksft_test_result_fail("cachestat fails with a mmap file\n");
 		ret = 1;
 	}
+
+	{
+		int range_results = test_cachestat_ranges();
+
+		if (range_results & 1) {
+			ksft_test_result_pass("cachestat handles an unaligned range\n");
+		} else {
+			ksft_test_result_fail("cachestat handles an unaligned range\n");
+			ret = 1;
+		}
+
+		if (range_results & 2) {
+			ksft_test_result_pass("cachestat handles a zero-length range\n");
+		} else {
+			ksft_test_result_fail("cachestat handles a zero-length range\n");
+			ret = 1;
+		}
+	}
+
 	return ret;
 }
-- 
2.53.0

