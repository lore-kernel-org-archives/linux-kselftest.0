Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561249;
	b=cmxFFQ8y0Ik2tFkUP3XaUk6euOLY8mwlJkrcz5GcdBWQ7TDXBHlwjms2E/ZhgLxDzV0h
	 0VHOjui9N0+Ai7xG0tY012t3N0zU5nXc356IYZtYHrCyGF1NWRhiPEkX/tzKiJ7C8X+Ot
	 12HDYLr/lE9J12SGutBNpRpqMFV6u1966PxKMaPH0NSbIjb1BQn6vc1lvLiZjwvPogjax
	 hLKupGt7S52aQCs0VDsCYx5A1WKmrgAhIBXyyjKpGAAbze+0j5a7+HktkiCwrXBDmQLfP
	 qrGJeaguv5qvnkSgdK2MUunvaJjfxDvqwjnOxFMw/UjqOUuMIy7XmaFcubsBPHuVaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
	b=Nf/HUGv2LmDrxWkz1fBzSnDWkHMyRUWkNqHYSW6pMhoauiUp7gjpExME1rcLX3GkTG3g
	 k/1KOzF8DuYG7yi8jg0/6ZIpmOpZurPSb0LP3vGjdtJvA+aF6/5T3jfGWocMiYbwrpFY+
	 ykzaf128kg7WMdGF5n2FKgRRXgh9lreD8sNXmZ0IGlOwykDERtXkfbu6cFPirUVphCYBI
	 g7ACjEU5wtX8SxLmVMpqkKOLTE10zI+/WartOAiqeE90R+c15EvzXxSiGdmHqyi7nnmGe
	 FlOMrjNiICns02Z8Wxfsg9b/fV3XOBahEUCDD4g9sLd2mZ8alPEtyp1SSsCTO4yoxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HphsWIkO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72BF606AE89
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72BF606AE89
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HphsWIkO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so50170705e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561247; x=1799166047; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
        b=HphsWIkOub1dd1AL5CIyMobznqTekpZEyotrZpwkXTTbCTJ0Vj6YtOw+dScU5MFLzu
         W4UB3M2ZpBSyex8rjTy+nYXdhXC9HPgB09y6XdjGzF4cvyN1I6E9vGje8sl9dzeYOAtA
         rZwtsuBxmzd7ZQ+v/kiAI9jjK49+N4HByY1qs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561247; x=1799166047;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
        b=JzU59fO8z4vJw3AtRSz4pm15xWfJZ2/DN5/EnuG5KWUNtKVJDWQei/dNyPax67xOYn
         aS88AXydEnRGhCTmKlyXrCH8friO7aI72F7UQgnpIkeH3jlua7wIs5v0co+ofdlVZpnb
         kcpgRuQF9v1Xosj8IGFZKyHcYaeejZE3+iBQfXucyX9XzUAW7wuKIwLWxMOXornUDxFu
         VT+bOPLYOtqf4A7adE/hzGsCpyG9/cIXa28uaoU4frg/GkO0wl0wren4Rhe3qCpBVL00
         hPyfJN8/K4TXn2CFLr5JLCeKL9X5sxdGijXPax21jXV5M+fBhfebo2NcJ0qcMPtE2vTv
         r+iQ==
X-Forwarded-Encrypted: i=1; AL+hErFkYghqGLdtw2Ihaxdu+sCaitZNbj+IXKlvtyepJ82sTziDWzzCcp+xE+TNYRPobOcMmHmnPpKP8t6mSDWZOBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrrN9nNq+uz5FCFgvLjBD3R3AyUQ7KU2AM0hQfeqqEulMp7RmH
	e2k7Pg6gJdudHZ/SGkfeEkpALbqA0S1kKJ8jhFzZRff7JivmtdYdP57epSSwuU5Ypsg=
X-Gm-Gg: AZFdTZcbJOcBp1AjedKB8cJoaR62Zvz/pTEzeRAmbV8MqQtyhPh1t3ygnO77qluhby+
	8QwOwqyLwUAYrootfg9tddO3LBZzpxcwLG1L8FfhnJrosUHg7JUrGqoVvh2A6LuRJrK8XzarXSX
	7gM9GWNj7ATkhNa5lcVGnTvsQPLNIMHupWGze7Ix5/S2JtDBiO6B5Pl5bzPrirPjeDaJP0BFP38
	vNwz5EzUTEbKuEoJqhZxQ2uVw+/adwlcUTI8kHY/jnMKkb/V/Qno1qnD/AT3r71wPSsphCV+GFC
	ZSPs5lEmQpxpuGDghNM4BV9LEX4tcTwLC8HFcTzxxNOfSIOeTqY/Oq0qwE8dQ0l2oTWVRDKSGgA
	mI5xprmRGIbJeM8fv1p8CmWNYojAzK20Fga9bZcZW5FSlgAYbxv2+lbCVbv9fE+5JhHaThaCEMt
	hiE62JStK2NlYt2A5mLXszInSCIq2dGF8SH41Ynl47XYiYcxtH9p1HPmZbKqaYbJ8n0lqRwFcZ+
	L+cznQq150bhZn0YYXo8zPGZVbg8jYAVCQMVWKibbsq7suIYeUm1LIGux2ZlV6FlKPz+TL5xcaB
	QwKe01MpehLhA4U4xFEPQ2G9jCgOjv9cdrjobiQNZFXoqN1qUw9kRWM6JVTnYd1TYKEOgVjpO8H
	0HrS8c4pf+VSRgNpGgxSpUsEgy4P8aeDURoJESMHU1+UmHa326XgBQogoL473Vn+ZvfU8EgY0rm
	6YMjShzD29vDRbcrynZQ2ZH9T8TT3/phbFUN5UWp5znbQLlTfIiPLRYi6JvbebWWuWo91qkztLZ
	HXdDxzKbziMoZnx/cDKLxdKV9UnoiG1Rg==
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr370214495e9.32.1798561247209;
        Tue, 29 Dec 2026 08:20:47 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm793495135e9.5.2026.12.29.08.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:46 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:38 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file accounting
 across kexec
Message-ID: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Check that each retrieve is counted while the session is still open.
Finishing the session should count its unretrieved file as dropped,
while a file in an unclaimed session should still be held.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 246 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 5 files changed, 255 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..78a4419ff610 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -2,6 +2,7 @@
 
 TEST_GEN_PROGS += liveupdate
 
+TEST_GEN_PROGS_EXTENDED += luo_handover_stats
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
 TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..31bd8f0ec3a9 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -37,6 +37,11 @@ static int mount_filesystems(void)
 		return -1;
 	}
 
+	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0) {
+		fprintf(stderr, "INIT: Failed to mount sysfs\n");
+		return -1;
+	}
+
 	return 0;
 }
 
diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
new file mode 100644
index 000000000000..4c23ad0c140d
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -0,0 +1,246 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <libliveupdate.h>
+
+#define LUO_DIR "/sys/kernel/liveupdate/"
+
+#define SESSION_CLAIMED "stats-claimed"
+#define SESSION_UNCLAIMED "stats-unclaimed"
+
+#define MFD_RETRIEVED_TOKEN 0x51
+#define MFD_DROPPED_TOKEN 0x52
+#define MFD_UNCLAIMED_TOKEN 0x53
+#define MFD_UNKNOWN_TOKEN 0x54
+
+#define MFD_RETRIEVED_DATA "retrieved before finish"
+#define MFD_DROPPED_DATA "never retrieved"
+#define MFD_UNCLAIMED_DATA "session never retrieved"
+
+#define STATE_SESSION_NAME "handover_stats_state"
+#define STATE_MEMFD_TOKEN 997
+
+/* The first open starts deserialization, so read these before it. */
+static struct {
+	int err;
+	char state[16];
+	unsigned long long sessions;
+	unsigned long long files;
+} before_open;
+
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		fail_exit("open %s", path);
+
+	n = read(fd, buf, len - 1);
+	if (n < 0)
+		fail_exit("read %s", path);
+	close(fd);
+
+	/* A full buffer could hide the rest of a malformed value */
+	if ((size_t)n == len - 1)
+		ksft_exit_fail_msg("%s is longer than %zu bytes\n", path,
+				   len - 2);
+
+	buf[n] = '\0';
+	if (n > 0 && buf[n - 1] == '\n')
+		buf[n - 1] = '\0';
+}
+
+static void expect_state(const char *state, const char *expected)
+{
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("state is '%s', expected '%s'\n", state,
+				   expected);
+}
+
+static unsigned long long read_number(const char *name)
+{
+	unsigned long long val = 0;
+	char buf[32];
+	char *p;
+
+	read_luo(name, buf, sizeof(buf));
+	for (p = buf; *p >= '0' && *p <= '9'; p++) {
+		if (val > (ULLONG_MAX - (*p - '0')) / 10)
+			break;
+		val = val * 10 + (*p - '0');
+	}
+	if (p == buf || *p)
+		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
+				   LUO_DIR, name, buf);
+	return val;
+}
+
+static void expect_count(const char *name, unsigned long long expected)
+{
+	unsigned long long val = read_number(name);
+
+	if (val != expected)
+		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
+				   expected);
+}
+
+static void expect_counts(unsigned long long retrieved,
+			  unsigned long long dropped)
+{
+	char state[16];
+
+	read_luo("incoming/state", state, sizeof(state));
+	expect_state(state, "deserialized");
+
+	/* Three sessions, including the one carrying the test stage. */
+	expect_count("incoming/sessions/count", 3);
+	expect_count("incoming/files/count", 4);
+	expect_count("incoming/files/retrieved", retrieved);
+	expect_count("incoming/files/failed", 0);
+	expect_count("incoming/files/dropped", dropped);
+}
+
+static void read_before_open(void)
+{
+	if (access(LUO_DIR "incoming/state", R_OK)) {
+		before_open.err = errno;
+		return;
+	}
+
+	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
+	before_open.sessions = read_number("incoming/sessions/count");
+	before_open.files = read_number("incoming/files/count");
+}
+
+static void expect_before_open(const char *state, unsigned long long sessions,
+			       unsigned long long files)
+{
+	if (before_open.err) {
+		if (access("/sys/kernel", F_OK))
+			ksft_exit_skip("/sys/kernel is not available\n");
+		errno = before_open.err;
+		fail_exit("access %s", LUO_DIR "incoming/state");
+	}
+
+	expect_state(before_open.state, state);
+	if (before_open.sessions != sessions || before_open.files != files)
+		ksft_exit_fail_msg("%llu sessions, %llu files before open, expected %llu, %llu\n",
+				   before_open.sessions, before_open.files,
+				   sessions, files);
+}
+
+static void run_stage_1(int luo_fd)
+{
+	int claimed_fd, unclaimed_fd;
+
+	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
+	expect_before_open("none", 0, 0);
+
+	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
+
+	ksft_print_msg("[STAGE 1] Preserving two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_create_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_CLAIMED);
+	if (create_and_preserve_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				      MFD_RETRIEVED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	if (create_and_preserve_memfd(claimed_fd, MFD_DROPPED_TOKEN,
+				      MFD_DROPPED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_DROPPED_TOKEN);
+
+	ksft_print_msg("[STAGE 1] Preserving one memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_create_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_UNCLAIMED);
+	if (create_and_preserve_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				      MFD_UNCLAIMED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+static void run_stage_2(int luo_fd, int state_session_fd)
+{
+	int claimed_fd, err, mfd, stage;
+
+	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
+	expect_before_open("pending", 3, 4);
+	expect_counts(0, 0);
+
+	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
+	if (stage != 2)
+		fail_exit("Expected stage 2, but state file contains %d", stage);
+
+	/* The retrieve must count before the session finishes. */
+	expect_counts(1, 0);
+
+	ksft_print_msg("[STAGE 2] Retrieving one of the two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_retrieve_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
+
+	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				       MFD_RETRIEVED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	close(mfd);
+	expect_counts(2, 0);
+
+	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				       MFD_RETRIEVED_DATA);
+	if (mfd < 0)
+		fail_exit("second restore_and_verify_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	close(mfd);
+	expect_counts(2, 0);
+
+	err = luo_session_retrieve_fd(claimed_fd, MFD_UNKNOWN_TOKEN);
+	if (err != -ENOENT)
+		ksft_exit_fail_msg("retrieving unknown token %#x returned %d, expected %d\n",
+				   MFD_UNKNOWN_TOKEN, err, -ENOENT);
+	expect_counts(2, 0);
+
+	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
+	if (luo_session_finish(claimed_fd) < 0)
+		fail_exit("luo_session_finish for '%s'", SESSION_CLAIMED);
+	close(claimed_fd);
+
+	expect_counts(2, 1);
+
+	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	/* Finishing the state session must not drop anything. */
+	expect_counts(2, 1);
+
+	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
+}
+
+int main(int argc, char *argv[])
+{
+	read_before_open();
+
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..4f99a8160c85 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -16,6 +16,7 @@ failed=0
 skipped=0
 
 TEST_NAMES=(
+	"luo_handover_stats"
 	"luo_kexec_simple"
 	"luo_multi_session"
 	"luo_stress_files"
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..eaab277eb978 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -150,6 +150,7 @@ function mkinitrd() {
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
@@ -162,6 +163,7 @@ EOF
 	cat > "$workspace_dir/cpio_list" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
-- 
2.98.0

