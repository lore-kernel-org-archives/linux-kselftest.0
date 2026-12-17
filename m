Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527502;
	b=13ck3oyquOFl38h+WihiWxQt4fCIt4P5fSq0gcchPE+qJhOptL8i3IwPVrN/OJ+BdVq9
	 ISracKqWeQk89oPoIcLYw2Y5Mo6ThIrV25mDJtJv3y1oH7ehCrs9iwLWltnqqj7/VTuui
	 iv2ltMJxOyo76gp1EnDM2YK81ove680VmAR29eYztYzax2h7OpIgjtG2/mi39Vf1ntcri
	 TSsLVC59D7xL//1N4jG1i4UiARs7Xia9jiLaCCjhiMzz5QOZD2UONaCBHt+Ra7jVqLhAT
	 iuHO9ef4gsVPEAWD5Y9e23h/kQ26TqBp3layWBUX8fsqegdj/5DlnHYGgMU/EVJb6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
	b=N95lv5ZhU4h45Qa4wfxLKlR0mlpU6AaOQSqK2FVgS7jO4g6/4lMhbo38CeZfaiqVQe+M
	 EcFiK4zozcqhynNKmYpI4YLfEnB2yZr/Q2+HEak8lvsiJ5GTujLNqTeZD64VqlwTBcNCN
	 2iXplDGm1Qv7SLQu3j81dQFClk/UjZROF/nW4cjHMKuRWRLQTDfpZH6Y0o83SyjFnOfsJ
	 59XAAWukxIJqErdGqxiAQN0pegm41VOJhPIBXaBzBTE+BoHDq3a1Xg9AdRB9eE882vcmj
	 RbcM9IWDC2+m371PspyhU09J0Zyo9OKwVkYolJ8dpbQevyjQiGFF8+AK6RjS6SszRMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdMnNjFL;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4A060A3821
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4A060A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdMnNjFL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so8773945e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527501; x=1798132301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
        b=hdMnNjFLF3h4O5RvXiwOVel71On2S+YHATOKE0mNDfdHPIVDv8PjFEx7r7RwIJ/MUC
         +nENQkY91xdv6FUDhQ83Qv28gfypdTExNDxTWO/Jo/l9Opk2oyh+g7W5XVF1LqnD5T96
         j6KwKVGd5ka7YRCIrly/X51oaQk0kmvmXPPdNsTjY9cls/zoeLMfp7nFNsky6T2LLWAm
         Ku8Wi2tm4Vvlt0+U5JasTIlZ0veyk4sYUql30WA42Q66HaZxFPBU765uOlhDnO8qE03u
         IufQmqWlTQCi5ftUfGlB4uoP6ztagTfQ2Y2yqpwrlbyjVbDst7o4uw+b87UN9lg0fxX1
         Lh1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527501; x=1798132301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq5xst+fgRIwGsAAhY8oJJadLIuwjvtieBTeTRBbVfs=;
        b=cYPIPApVOBoAoJrTNV3o+9DwVHZx/CyytWHVI8+OGushJNLJZuKifDEGxPPTrwXy4J
         qUorHFmM/sgf4tDm1n0zX7bsfRPjpEmGV+KTz+xcFq6Wd6bbXrAUXTRuEHTXk5FtFUh4
         Ib4DfGQ4c/2tzeXUJeIIsWw31a6HBvuFT+AKcVs+GVNharrgxDNSseGvyBPEHpK8fxZO
         CyYC7NNOaDQ5bDkBz+evNh5TrVU0RtboAB0YXyMv0cMpDMehvo0PtQ+a7YaorNuDPlCr
         SdJtCuCN6V85kBBP5mBT6zTO+iW8B04F+xFiVg5/wIVZPJkeRyhbk3d3qO0zHYkUCZc/
         PVog==
X-Forwarded-Encrypted: i=1; AL+hErEXUPgJ5mUk/0/fQfMw0AxDRDWEiel/8fLBzCt9RWd+wsWfEEEFczN8IxDETHKQPsSe3xAj0iQFPUB1H/qgmmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIqpVkBUqbjNvf4dBdmSnPmFd9IC8+LORaGhHP5F8wXJZA+fpG
	JpHeWVMKrHXS2+53H3YfoCYvzaKJELk9ibiiyXo6YcptaIEol0s7ev9k
X-Gm-Gg: AZFdTZeATWOpN4XOeUKUcQyM+dyxr9gdVfr02WuAmp/jnzxG+5qmuuZg+EUIxSQ2dAe
	x1VqE/bi5mAQjGktYhbVqW1LkiFup6CeqN8bW8AEqNAeD7yDcY18K0xiuHkWnL0WNxN7fwS6FfF
	2cX1Vap8Mv18DPcLvGwp9pT+ZDhx0qN3w50yGnQNhnkZzE/IW/hZ1EMNOaVPwmrSPpo75bkx11K
	+Dpqy9iPbrrbTxjSYEnu5pICLGeOY23v9IWyNNn4h3hPb+wRRBgK6xRRHq24aA5ui28bAdn2Jla
	YWGIPsyqqLobfGeruBu5tlOHVpxZB3wYSXSnIJfhCJFTFNjOJFBHj2Lta7d2Ms1E9Nk2uBXdiWb
	NVIhjmvlVpPgQxvODKlJjPUmMKIh1LrZuxTY0jtYWgUBUdEe/WhiLIw+cYyndBZdq4vNd/PTUJV
	crMkwlR5zWsTJAWEJJUIocgE7bUCuRYnc1lvn7Ih+j+W8eQEY9JTQd9hAys12hmkoVBkrfHCUOr
	8Mz7GKss0t8ZuAAuVhIUGJNKurLEL4XPziK+WeO35uQfrzAUnHmf4jOqWMCYl/Zxw6m2KBLkE1B
	dXt2qmadKsbFNG2Ob9IzVmWxvj/BW8hvL1bh0OuaIAdJmTzOEJAlACxlXk6fwEyfhNswqwTPJSg
	TX+PL3NeCRCi7Nmxycg2B
X-Received: by 2002:a05:600c:3b8c:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bda39f2499mr1963765e9.12.1797527500798;
        Thu, 17 Dec 2026 09:11:40 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2585015e9.3.2026.12.17.09.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:40 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:00 +0100
Subject: [PATCH v3 10/27] selftests/landlock: Assert audit initialization
 in fixture setups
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
Message-Id: <20261217-selftests-refactor-v3-10-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The audit fixtures check the result of audit_init_with_exe_filter() and
audit_init() with EXPECT_LE() and continue with a negative audit FD
when the initialization fails, e.g. when auditd holds the audit socket.
Every following audit check then fails with a less useful message.

Use ASSERT_*() for the audit FD and for the audit_exec filter
initialization, whose result is used by the following calls.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c                | 8 ++++----
 tools/testing/selftests/landlock/cap_test.c                  | 2 +-
 tools/testing/selftests/landlock/fs_test.c                   | 6 +++---
 tools/testing/selftests/landlock/net_test.c                  | 2 +-
 tools/testing/selftests/landlock/ns_test.c                   | 4 ++--
 tools/testing/selftests/landlock/ptrace_test.c               | 2 +-
 tools/testing/selftests/landlock/scoped_abstract_unix_test.c | 2 +-
 7 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 81cb31aa32ad..63b1b2a04eee 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -49,7 +49,7 @@ FIXTURE_SETUP(audit)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -652,7 +652,7 @@ FIXTURE_SETUP(audit_flags)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -841,7 +841,7 @@ FIXTURE_SETUP(audit_exec)
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	self->audit_fd = audit_init();
-	EXPECT_LE(0, self->audit_fd)
+	ASSERT_LE(0, self->audit_fd)
 	{
 		const char *error_msg;
 
@@ -854,7 +854,7 @@ FIXTURE_SETUP(audit_exec)
 	}
 
 	/* Applies test filter for the bin_wait_pipe_sandbox program. */
-	EXPECT_EQ(0, audit_init_filter_exe(&self->audit_filter,
+	ASSERT_EQ(0, audit_init_filter_exe(&self->audit_filter,
 					   bin_wait_pipe_sandbox));
 	EXPECT_EQ(0, audit_filter_exe(self->audit_fd, &self->audit_filter,
 				      AUDIT_ADD_RULE));
diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/selftests/landlock/cap_test.c
index 35a419c46764..0bc248cab5f6 100644
--- a/tools/testing/selftests/landlock/cap_test.c
+++ b/tools/testing/selftests/landlock/cap_test.c
@@ -1018,7 +1018,7 @@ FIXTURE_SETUP(cap_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index fb7db4e1cdf3..dc7b147abdd1 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -7559,7 +7559,7 @@ FIXTURE_SETUP(audit_layout1)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	disable_caps(_metadata);
 }
 
@@ -8083,7 +8083,7 @@ FIXTURE_SETUP(audit_quiet_layout1)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	if (getenv("DEBUG_QUIET_TESTS"))
@@ -9660,7 +9660,7 @@ FIXTURE_SETUP(audit_quiet_rename)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 
 	if (getenv("DEBUG_QUIET_TESTS"))
diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/selftests/landlock/net_test.c
index 50b637354b51..c1b6e288c965 100644
--- a/tools/testing/selftests/landlock/net_test.c
+++ b/tools/testing/selftests/landlock/net_test.c
@@ -2957,7 +2957,7 @@ FIXTURE_SETUP(audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	disable_caps(_metadata);
 };
 
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 52206ad94eca..e9963a464fce 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -1948,7 +1948,7 @@ FIXTURE_SETUP(ns_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
@@ -2614,7 +2614,7 @@ FIXTURE_SETUP(ns_proc_open)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testing/selftests/landlock/ptrace_test.c
index e0e7f95e889b..10371c1830ad 100644
--- a/tools/testing/selftests/landlock/ptrace_test.c
+++ b/tools/testing/selftests/landlock/ptrace_test.c
@@ -323,7 +323,7 @@ FIXTURE_SETUP(audit)
 	disable_caps(_metadata);
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	clear_cap(_metadata, CAP_AUDIT_CONTROL);
 }
 
diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
index e006dba61652..5e8224623780 100644
--- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
+++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
@@ -288,7 +288,7 @@ FIXTURE_SETUP(scoped_audit)
 
 	set_cap(_metadata, CAP_AUDIT_CONTROL);
 	self->audit_fd = audit_init_with_exe_filter(&self->audit_filter);
-	EXPECT_LE(0, self->audit_fd);
+	ASSERT_LE(0, self->audit_fd);
 	drop_caps(_metadata);
 }
 

-- 
2.56.1

