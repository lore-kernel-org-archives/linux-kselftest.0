Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806032;
	b=Cq/Lp0QIgm3hUs/X+l3W5HNuwKe+il+Vk4LofYaYS4/fJyj8TJ+ueGDWxAxjbXQJLAUb
	 RQShefpq3dkrWaR6xBLyRKJnrt/FEbKfApG7Puu1CQ9C8Tj8hIYqYDXUNFYbSWM7pe3Fj
	 ijI+/nG8XY99+x50so4FgzA4IZGnwy9roXfHQoNr+ynTc6uuOix0O1Tkds4yEb3TNGqC2
	 vxgR1bRUX+UwbGC310ngUXwfKnFfdgnW5rBEW83OnmXIQG/69pmNYdcfmWtssxjY3DdRT
	 fL7jhBBJlbL6qpdA2jSaDRSIDnAY+Xya8J5oOU0NjzB0Kezg36JvRhrk/vlbK3OJfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
	b=lXA0rPzERlgWpsC0aTqO/pJdstPFqvVimbBCmYroUZmYuQxrjIjr0+iCtJwovQN5fzFu
	 fBMVGj6XgeJNqb+M7AJU9svt5EOyoV6A9Vr4IjaSGSW4dHcQ3VOoz7/UU67UG6g06E3zC
	 Eb6pfDGkuJNJdparI6+GOcQtTaA7xVGE9lLGQWWTcxg+hQZQEu0tNepaYtZhgaDszSFd5
	 gKiUN5Z7EqbP0LH/pdydWDPrUugU44/u5tFe8sjgjRajxg/K7Oy5A7+8H9fHANPb30Uzv
	 xqbwN7lh1b/1wlSEJRLYN9ijFcOtfLiQdpqUCC05MO9bKTCJp6Q9bJuwEHGSlygjyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVHK5fUw;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CE8606A687
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 12:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CE8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVHK5fUw
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a86637fso43703655ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 04:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806031; x=1799410831; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
        b=fVHK5fUwZAZZtqtQLlcM9/sANCpCuV41PJijhawxVGHwXkCw0glzHGKRgvHh+nMOUf
         24y8pVf43MyhL3OAH3NwCqqaXc90GROzn2vCEwVLxpCyExq97jv6z0QipxI68mudbohm
         Rf6+oeYsCMtjjeiDbkTFWx9sJrQAQAUEZ49nhWnKKkc6VH1SYKIpaENH5p7ywV4USyZt
         H7bcDst/lXOiNJklIZtfI8MHvp/SDq+tccUzSH48LIzIwO3epODCZdpWNAj5RBBBczJk
         skdcF+ExxftH9ae9N1Qn8QKaUK96RShMmz/dfA6RDXSIeR/NBpf6XKGql3pAZzHqxpVf
         oXoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806031; x=1799410831;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s6+S8u4LNg5wq791Y6R/3bsCOrtfnVegqRPOopEpdtI=;
        b=TcJptIm3C3ysO72p2GTDgrECSQirMLUNXPq0K8j/BnApH+GTSXdXmYqr/ZXgmrrm7s
         Ko4ubnDFZ8H/orAVl99bygvU2Iryl5y6rkHaPrPxW0742siH7/jvXWaJ6xBQpdXNAo4v
         ZeseQ8xsgH2FxWK7VImCoayhBFL0PuAo9tSjn5eL/xKGHj7DxOIGzttLNN3kBNh6k0fB
         U67skwKBYwLevFvvAxW3gSII/uIJQLQRm++zpugQYLLtaM9ycPnkfHrycpU7B9WuXJT2
         eaQChBjcYf61qLaV477+cj7xA2m4KRSijrFiBVEUD73Wc4PDjGfdyMG16uSXBjRSSBEq
         p3bw==
X-Forwarded-Encrypted: i=1; AL+hErH5QffxdMv5EjmHlHhWWPXWt4/bbzK3nHs3Li7JhebibA0bqJTXoUvDXq4c3blHjeswU94eD/87HtCZ6sg69B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNU70/BqWBSz2RRFvv/ZH/YzrI5lQLvLG+cqq6+SWVHyHtedai
	TFL7S3L8cEr4iDjB6c7Yj8vcnQtksZZNBlqgUgs8VBq0G4OnVYW9tGZw
X-Gm-Gg: AZFdTZc8FZKfy9S0bqCtORzwkXMP4+syq5hlvjbagI3WculdDz1OobKbgWBzb5zT+Ao
	TEL9zmioz3Vrs/Br7zRpMuHjmZkd0XKh3sAxVg9bD7RDAaL5n5fOL1Lc7VkdJOaq/CpyRJuYVs0
	IKYkbzbxB8fyHmUlWbZPSWLJqbbcvZ+qOULY9ZsV9s9Ncw4T+agoQARnur0x5j1S+1pprTnw2m4
	ukKyCyHcHeMO0ndabFOX+ijgVm8GgPaRog68TGwzcwjCQuCIM0jEQaWRH7sDoIfzhxJr9Htz+vv
	8Ii3jJ0zuk5q+Nlkqbs2RCrjpkpYLMeaz8xkH8TxEFP6lrkJfnNVgi6ymOY0pz8g2tJGuhkYQ8M
	MNddY78Z3IPo8yu3686fSslAYnUZ4lJzR5TwEALTud6jE3X95Y8bigxVt0PqTAJYGqmGkNiBHAs
	UTtEHKMLlqIrgSaFJNqPOM7o30a0aCRAMsbWjOfQ4T3Xx3CW4Da39ad46NOB1iSvs/vdOdfvARQ
	fyX01aTTVRTd2M9NN4wUg7z4yd54npofYC94VmYofGkjCsm8QlSbs3fyC8KQ4TPQQgFNtevmmrp
	gc6aJ9iyME4+C8BAstfrKmF7dPBt287mBD4lkc2LIjvi0VVbHKA5Iw==
X-Received: by 2002:a17:903:41c3:b0:2f7:6f9b:752b with SMTP id d9443c01a7336-2f77239e32bmr257251635ad.61.1798806030901;
        Fri, 01 Jan 2027 04:20:30 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm268752425ad.1.2027.01.01.04.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:20:30 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Cc: brauner@kernel.org,
	jack@suse.cz,
	thnkslprpt@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/filesystems: Check statx and fstatat flags on empty paths
Date: Fri, 01 Jan 2027 12:20:27 +0000
Message-ID: <179880602734.956373.2029803639238186702@gmail.com>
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
Content-Transfer-Encoding: 7bit

Commit 675308db518e ("fs/stat: reject invalid flags for empty paths")
fixed statx() and fstatat() accepting unsupported flags when they could
use the file descriptor directly.

Exercise both an empty string and a NULL pathname on a real directory
fd. Check that AT_EMPTY_PATH alone succeeds and that adding
AT_SYMLINK_FOLLOW fails with EINVAL. Use the raw system calls so libc
cannot redirect fstatat() to statx() or assume a non-NULL pathname.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Both tests passed on x86-64 under QEMU on mainline (19ccdec18fd3)
and linux-next (742bc5bf1c12).

With only 675308db518e reverted on mainline, the same binary failed
both tests: statx() and newfstatat() returned 0 for the invalid flags
with both "" and NULL.

 .../testing/selftests/filesystems/.gitignore  |  1 +
 tools/testing/selftests/filesystems/Makefile  |  2 +
 .../selftests/filesystems/stat_empty_path.c   | 51 +++++++++++++++++++
 3 files changed, 54 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/stat_empty_path.c

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index fb4e903fe8..e5a9ee5326 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -6,2 +6,3 @@ fclog
 anon_inode_test
+stat_empty_path
 kernfs_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index c2b3fa98a6..13f825bcd0 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -12,2 +12,4 @@ LOCAL_HDRS += wrappers.h freeze/loop_util.h
 
+TEST_GEN_PROGS += stat_empty_path
+
 include ../lib.mk
diff --git a/tools/testing/selftests/filesystems/stat_empty_path.c b/tools/testing/selftests/filesystems/stat_empty_path.c
new file mode 100644
index 0000000000..36d3e83dd6
--- /dev/null
+++ b/tools/testing/selftests/filesystems/stat_empty_path.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Check flag validation on the AT_EMPTY_PATH fd fast paths. */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+static void check_flags(struct __test_metadata *_metadata, const char *path)
+{
+	const int bad_flags = AT_EMPTY_PATH | AT_SYMLINK_FOLLOW;
+	struct statx stx;
+#ifdef SYS_newfstatat
+	const int nr = SYS_newfstatat;
+	struct stat st;
+#elif defined(SYS_fstatat64)
+	const int nr = SYS_fstatat64;
+	struct stat64 st;
+#endif
+	int fd;
+
+	/* AT_FDCWD would take the pathname lookup path. */
+	fd = open(".", O_PATH | O_DIRECTORY);
+	ASSERT_GE(fd, 0);
+
+	ASSERT_EQ(0, syscall(SYS_statx, fd, path, AT_EMPTY_PATH, STATX_TYPE, &stx));
+	EXPECT_EQ(-1, syscall(SYS_statx, fd, path, bad_flags, STATX_TYPE, &stx));
+	EXPECT_EQ(EINVAL, errno);
+
+#if defined(SYS_newfstatat) || defined(SYS_fstatat64)
+	ASSERT_EQ(0, syscall(nr, fd, path, &st, AT_EMPTY_PATH));
+	EXPECT_EQ(-1, syscall(nr, fd, path, &st, bad_flags));
+	EXPECT_EQ(EINVAL, errno);
+#endif
+	close(fd);
+}
+
+TEST(empty_string)
+{
+	check_flags(_metadata, "");
+}
+
+TEST(null_path)
+{
+	check_flags(_metadata, NULL);
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

