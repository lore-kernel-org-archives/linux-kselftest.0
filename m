Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861080;
	b=WY7yUNl4gpoNOPXyCRH4ddpnCsHmdwlTsfgyv0+3sHV+yxdnHJgMyFXLt9lU/uQY+ubn
	 4G1ZwuDnH1Z/hSF0znmLQRzMPE+ZNLHQsVvPtIujNNam08Y+JAVljZ//fDXbJTjNTyDkT
	 1ZOwruIRAtbS2UZ9HtUtGm2mgaZsR0/NuRIX7NVNVjFK5MWkT9rAuOL0o7ZZITMQ5qyfB
	 5WkWfYAGJ38Zw2WpWHObej87OS8sgQvu3Vahr+c8nW+LhykXOkLyLS88B7KWFzenHMwwK
	 9Isgv8y35V1x8xmDi0jNIsq9g9/qoPp4VMJYEthsWJ78GEj9tKjO5HzpLhJw3t+LGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
	b=4ZqVBViS3CK82TauKMmikjScFxTuyBEL1v3z5TLbczmCXiutnfZ2NV2ImEQn9XI7XHbA
	 2UTrqErIlo3sLL8zf1hL3fJQe/atQQ9VcJ4U0n+rPTp1zPj+BYmw0UPhqa64xFTllJPOr
	 5xHoRdag8cq9DoU4bHUe0eCZUm00o4AxCRILMOpWnHdLLPVVi3ZVsCzNXpRvg3OoU6EFa
	 XaRBXH+PKLwzeMoh15VdIMJLe4+okk72gI7zclcVYdcU/HAhdsXveDU7OKHmkw1LtnDYN
	 uYfT8ooD05G2A1ejt8qtve3c+47GC8vefjNtR4UOyPU52ZLBYB+EnHEJYHEGlMWl5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3168D606A335
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 13:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3168D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0kIc7bb1
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2023091b3a.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 05:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861079; x=1798465879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=0kIc7bb13GlvsFMabp4GZINc8BBlBWvRj6hpZS2tGwc/cMej92SefVTFRk/mQhvFAw
         CxBRdV08NfioFdBPVjXiDqWUmEsqMXWS6e7K4Wv5uQHoAMBMU4UTj9Kmjt3aFoHa4r3S
         2SScE0WPzyWc06IvAmHujYkYClHb+17n4VDTI1ekUrLfO4rOdxH25kjIpspjdO+VfHcH
         4/geyXGM87YelIoJ9rTiMIN5YeO5a0g1tzhJx5IG3C0y+jJlPXLjdqqkG1qaQLwgpeNV
         T87W/HXO64HzvqYa1uG17N2PNLrz3mEv703uspmAPoiLWnDGGAnujnEdi15QRoXmG2Wz
         zMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861079; x=1798465879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCc9GtN9JApPR6rxJNlLRLZkUhr34n8jzqvkLcIZWJQ=;
        b=cWhc2DTYpHmLOAYz3EzIsMIfbZcXCUYDcZqLIaQKEmuy/ST/C6/pgqveSVmQCks4xT
         29odT4y2ED6sr8bQf0Heek3BGwOWZV0gqoFK+zsyt/wDV5pf8nQMT5ysdLYk7HQDdqz6
         t0+tp2YKAyjlcz6ULrY6UDx/KEbAa5DfGCtPxfol3i8KyzYVnfQw6ElBCg8mVqy/dbnn
         t74PZmzNQKvwAkWT6KuCFz5O2LWhV+TLVdQRiAU2BPQoBQElhVpGvZvmxQQgVsGIBS2M
         lk5A6F+8aZdSDNhBfeR8lgCHNM0tljTXd+dlyJAG08JJHFY8MhCcUmQXqgZoEfp9Roj6
         Jq1A==
X-Forwarded-Encrypted: i=1; AL+hErGg201W4KB2FK73TNHkS9ddyFUSyXBd/DC/2LMQxBTyonRCQe4+Nq08ZrHGX3bYBYI29jRu2DDps2yBwII9S0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeZP5ShbRgY2b9fgrNlK7qxNLQSmcHskqjgkqoo34sPx9oE5QB
	yE2YUCIpIqNWAJLt1tTPR4rfH/LCnQqWVFS+OGGOe7Wpf6QoNyuAoxHU
X-Gm-Gg: AZFdTZekD7BZbASwKL0vWZZKSsuTSMbkC5B/pfjkG4m7z/vQQn0FIsL86b+V5uRBdOG
	uYtwEdhNL3mXOd//RN9xTehIPxccJ7UVHUy1J4LPI5Bl+l+Zz4oObq2Lva6CT2AxM1CYf9utmFs
	IslusV1hLOoRuklGE/1PYbBL5E8DH8zt2/uarveiJSMNnaalnYUd1eL7slk14FPvGSel383KQbH
	8TcgCwagaXF3EQgmLpFBZoQX0nj6Qm8+if8QNrwRM/yugcOngTRPQLPTT1vJDuce77pjWTzTP23
	hqhxCR2PHD3/TgF9Xnd+vSkGDvP9B3xIiVIVwfpPcWvF7slLYPVWPxp4mw4WUpNLVxPsfVyFr2R
	qSq05LyqTKWvnyayXuaoyIn5m1lYvbUbqfKdgCWHOk6e2oyZ5bDXOXJ0ZJ7dEyMWsr9gUh7xU/J
	hKIECe7OWXp6g2wiJlpY05++zOOyAX+KKIidy0RIXhFZuaA+GiMdu8NMCw5f36IjUjOk3kziPs0
	Sxxq9kqglUAG6wc6Yjf4S9u3SweZm2ER/K+abiMhTbPDOj50dUM/iZVcbiavM/Dh8XoJb014hqg
	p7BDbmDLeh2S/qbI0GA4OFWj40mNm6ywWrdZ0I3BmO3n0oZOgN66WCwwYfHDDhQNCRndN/tuDWd
	lYkW1IISkJKJixc5R5pV4hCq1UH/OMAN7cC6btyIroxlXEmihILwsS/OTxJAo5PX+YK2+DHXvxd
	umYNFd29a9BBY/kIFzWOgn7bzZLTdlseCvjg==
X-Received: by 2002:a17:903:98f:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f590d44603mr60173135ad.16.1797861079456;
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:19 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 1/2] perf/core: Require PTRACE_MODE_ATTACH for user stack and register sampling
Date: Mon, 21 Dec 2026 20:51:00 +0700
Message-ID: <20261221135102.1770-2-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
In-Reply-To: <20261221135102.1770-1-elvandlie@gmail.com>
References: <20261221135102.1770-1-elvandlie@gmail.com>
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

When perf_event_open() targets another task without CAP_PERFMON,
perf_check_permission() checks PTRACE_MODE_READ_REALCREDS unless
attr->sigtrap is set. However, PERF_SAMPLE_STACK_USER copies up to
~64 KiB of the target's live user stack into the caller's ring buffer,
and PERF_SAMPLE_REGS_USER / PERF_SAMPLE_REGS_INTR expose its
general-purpose and SIMD registers. Because Yama only enforces
ptrace_scope on PTRACE_MODE_ATTACH (and SELinux, AppArmor, and Smack
likewise distinguish READ from ATTACH), an unprivileged same-UID
process under default kernel.perf_event_paranoid=2 and
kernel.yama.ptrace_scope=1 can bypass Yama and read a sibling
process's stack memory and registers even though ptrace(PTRACE_ATTACH),
/proc/<pid>/mem, and process_vm_readv() are blocked.

Upgrade ptrace_mode to PTRACE_MODE_ATTACH_REALCREDS in
perf_check_permission() when attr->sample_type includes
PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or
PERF_SAMPLE_REGS_INTR, and document this in
Documentation/admin-guide/perf-security.rst.

Self-profiling, descendants and PR_SET_PTRACER under ptrace_scope=1,
basic counter/IP profiling and frame-pointer callchains
(PERF_SAMPLE_CALLCHAIN), and CAP_PERFMON profilers (which already allow
CPU-wide sampling without CAP_SYS_PTRACE) continue to work unchanged.
Unprivileged DWARF unwinding (e.g. perf record --call-graph dwarf
-p <pid>) or register sampling on non-descendants under
yama.ptrace_scope >= 1 will now return -EACCES, matching gdb -p and
process_vm_readv(), and confined SELinux, AppArmor, or Smack domains
without CAP_PERFMON will be checked against attach permissions.

AI coding assistants (Antigravity, with Claude Opus review) assisted
with auditing perf_check_permission(), drafting this patch, and writing
this changelog.

Link: https://github.com/KSPP/linux/issues/117
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
 Documentation/admin-guide/perf-security.rst |  8 ++++++++
 kernel/events/core.c                        | 12 ++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/Documentation/admin-guide/perf-security.rst b/Documentation/admin-guide/perf-security.rst
index 34aa33432..f85a4c6cf 100644
--- a/Documentation/admin-guide/perf-security.rst
+++ b/Documentation/admin-guide/perf-security.rst
@@ -93,6 +93,14 @@ CAP_SYS_PTRACE capability is not required and CAP_PERFMON is enough to
 be provided for processes to make performance monitoring and observability
 operations.
 
+When targeting another task without CAP_PERFMON, events that sample its
+user-space stack or registers (``PERF_SAMPLE_STACK_USER``,
+``PERF_SAMPLE_REGS_USER``, ``PERF_SAMPLE_REGS_INTR``) require
+``PTRACE_MODE_ATTACH_REALCREDS``, allowing LSMs such as Yama to restrict
+cross-process memory and register inspection. Events with
+``perf_event_attr::sigtrap`` also require ``PTRACE_MODE_ATTACH_REALCREDS``
+unless both CAP_PERFMON and CAP_KILL are held.
+
 Other capabilities being granted to unprivileged processes can
 effectively enable capturing of additional data required for later
 performance analysis of monitored processes or a system. For example,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..2a3874cae 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14112,6 +14112,18 @@ perf_check_permission(struct perf_event_attr *attr, struct task_struct *task)
 		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
 	}
 
+	if (attr->sample_type & (PERF_SAMPLE_STACK_USER |
+				 PERF_SAMPLE_REGS_USER |
+				 PERF_SAMPLE_REGS_INTR)) {
+		/*
+		 * Sampling user stack memory or registers exposes target
+		 * process memory and execution state, matching interfaces
+		 * such as /proc/pid/mem and process_vm_readv() that require
+		 * PTRACE_MODE_ATTACH when CAP_PERFMON is not held.
+		 */
+		ptrace_mode = PTRACE_MODE_ATTACH_REALCREDS;
+	}
+
 	/*
 	 * Preserve ptrace permission check for backwards compatibility. The
 	 * ptrace check also includes checks that the current task and other
-- 
2.43.0

