Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527486;
	b=2icy2AZ7bWfRrZHdY6RRf1vK4AWtJr/WVRrQWY7jcX4069YynFigS+0BML/jACmCSJf8
	 PtQrFSEeGZIpNkkyflZrXUmHKR3zanzEmaCHASJNPolBJ4ZfB9vyU5oipHoX287FleptE
	 Py2ySzRHrlX4aM50eSKuyoBq4i8Nom8+AwnDC/5ysTaEV3/gTuvt9TOgALGZDFBIeamRe
	 JSGfcpembMcX+7H2Xu5QfRX7We3WrvMnCZ1ucL7AUD8BpTJnG1Cbl39FMRtK0QSIUS81J
	 VmUjs3mWbWquu/tWANWJ5giPlv9y4SjoOBMYoBUUOeQvbL+g0Cyl2x4dWKnl94Yk+4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
	b=I3jp1OjGqwOJcPqscYqyMEardidjn3pt/Kch/ivlaW72XGJguYO5pMO5VqgyjQMMmTr0
	 ejwlzfcQU50wxmVQPOV5QgNp9xCmCO3QEajtJDHKwIKlUrNJClyAARwR70q68WtTO9Cgo
	 4vxuOxa4iuPeaj3Ycmbv2D8JyZd8OVPx/lDfTXUPVQCLuCJxVw/WlSEsIHcTteZyExEey
	 4rgJSkWRCpqSxs7nn9YtijX84pPwgkwDRaxie4S2WCGtNPDQxiZsUoLPiMO+1lbxuLd1V
	 5ooKGbEZw1MFqhKDj3sZ9kjcGV2JDQkFmRv8qTLVSOjd3Hkh+OGqFiN25+jvwTZONaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SASv4q15;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE1F606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE1F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SASv4q15
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so10523905e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527484; x=1798132284; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
        b=SASv4q1569ElZcPAhEPz9Jx2xr2kPP0zZcbycJkS/V7gRuTiityF6rpKj7zfqS9F72
         KX02qeYF89Xr9kmO5f0ktMzEjRshR2bf2RFhO2JqkZpqe3C2gY6ATal5BUxSMBZHykFI
         Kj3ONqs30Onz4l3mzmDOCuM/oqEFjy3gClXCEaNnG8VpjU3iOr3gqK5BxDS9YoRZEYHp
         i/pZA7U2RxJbBIxoDKvE4BWDW9aCku7EoG/QHvlLyBB+fhfdOqX86ArKSNvRxP+OhVky
         XkNoqVU9d0pcWLXPgjoCPhoZDVg1aaPjZxjHrB9z28uiQp3T6zTNmxWqVn3YKsdcGe7l
         JBZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527484; x=1798132284;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJ205B2WNU4uMGrbZBxBtRN3YEyqJAmz9EFEtX5c8Ik=;
        b=KaUbaweLnZgc2KajrxLGQfvaQQfNCAfaXEa7zxN5MyHT0u74o3VHu9Rys1qQQuq71+
         tDag5pyDlkzSkbDJPwGS4FyJa1BEQXmbSDCpTDma1MrjIBV+YHkmGd2lIqhjFMlsYwL9
         zfqByJ5qt6GIYWTCRzkZlAUyz7JTWIWaMuYiYu8Lyu/4GXCVVNuUhSkipN9jxI2TNMfE
         IGU3wzW/bJNjWSODZtaoEKHP+dFmwaBBERIwn+BGza6XKczIBcZW6lA7+8/uWRTkLi5t
         tkyu+Zdps5iYo6hpU7k0Mvg+809rX9s7/NxLguCNTVrHIW9r0Vo7newGHbB4CX548P8Y
         sC5Q==
X-Forwarded-Encrypted: i=1; AL+hErFTMV8Y2HTh7TvT775TWSFk/gb/L5ENbfQhqu3N3n/eBPTvNrmNeFfRH8EBi/VEDABOpHqOjXW0wsncNSygdHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+RKCHhlc8gC/DQUMoxldkkPOjpCJBXv+sbNEWWrtZYjeccBeF
	UNfLBjaMSeUzYk3ocz209qT69RB23daQEiVIGb5fZNKgnmdhPhLUTMqa
X-Gm-Gg: AZFdTZfCapnSzz/i/5Vj3hTYJhnZjRTKxTs58NJh/SBxxQFh1fmJNbZNEY4uLbzFp1V
	wV1ryd2i5FecCOgG2ulYIzuDJKVoAbDJ5EStcu0LFfdAEtumCwghhtE0pS07WG5CwWzFGu8u7s1
	VegkkXO0SX5ZCoPqB3QHvTE1UbxaixgKht1XBf9Y6LO60KPc71bK2G0W2znFBq0vY31wvNksSlY
	clbFLCcME5mVSEpRFw+lBVhk96NyKjkxFMZkErOIS1m2tMhU5C6gLlFK75mIM3XxODZ6OIuPFVE
	bIqYcxyyD2Czx/jEm6oXrx3K8hf8NA7+Qj/YnvDPDi9eKy9orombttgVtkOc66cZzbxrncowpFP
	wipY9HR19mRSxpdIcUllA7N0ZLC96mX70bVFR14Ful8O7baIEzgaJKyKGZv5dTAX2mpBZdHQ19L
	NjeXgUxdxSZxwoC21Wk+Rp6qcnWTm7+aayiaWlj+9QIZQH4eZy9eDaMuajdN5ho5a9+VUc0hk/e
	5R7wUiYochD25k+WAy7FJ8TPgQ4L1aNjP/LgOJUDlxncHX3TvLyT2cvN+ZuY2Ffu5aIcD1jWRzq
	FXnv5hrVR6XKiXIIUtF++qCLtO4a4B2RDPjPx6bCp0CxqstDU4Ib44espEV3YSa2KtlpTBEljBb
	i01ZM+339+OimfKkG8iXK
X-Received: by 2002:a05:600c:4e12:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bd9e0ced1bmr47107555e9.23.1797527483708;
        Thu, 17 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm14807814f8f.7.2026.12.17.09.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:23 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Subject: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Date: Thu, 17 Dec 2026 18:10:50 +0100
Message-Id: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPwW7CMBBEfwX5zEbrtUuAU/+j4mDcdeJCYmSbC
 ITy77XTA1w49DjanTczD5E4ek5iv3qIyJNPPoxFqPVK2N6MHYP/LloQ0kZK1JD47DKnnCCyMza
 HCLrV8sioibUTxXgpF39boF+HP52uxx+2uZLqh4thgNxHNk844lZq2qBu1E5iCwTdGIw9KUT87
 Abjz40NQ3X3PpXY+9J5kjXlX4RaaaKn7c2qiQDBfpAj5VrLSr0i5nn+BeE3H/Y7AQAA
X-Change-ID: 20261104-selftests-refactor-4741be042e4f
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A collection of Landlock Selftest fixes
=======================================

This patch set is bundled together to be slightly less spammy,
but the patches are mostly independent.  The commits are ordered
such that the simpler and more orthogonal patches come earlier.

The patch set is LLM-assisted (and that turned out to be very useful
for spotting errors).  Needless to say, I have verified all commits by
hand, and reworked them where necessary.

The last few patches are a bit more cross-cutting and probably more
prone to merge conflicts, as they correct cases where we have been
using EXPECT and ASSERT in the wrong way (details in the commit
messages).  I believe that the rationale for each of these is
reasonable, but I am happy to discuss.

Motivation
==========

LLMs (and humans ;-)) have an unfortunate tendency to pick up and
replicate bad coding style patterns, so I hope that a broader cleanup
of the test style will avoid this spreading further.

–Günther

---
Changes in v3:
- Rebased onto master (v7.4-rc7-58-gdb76e4b3b62c).
- "Fix stale comment in audit.h" (was "Fix stale comments in common.h
  and audit.h"): Dropped the common.h comment fix, which landed in
  the meantime with commit 2c709fccbac5 ("selftests/landlock: Test
  capability checks outside the capable hook").
- "Use EXPECT for checks that later steps do not need": Use ASSERT for
  a series of renames and exchanges which actually depend on each
  other.
- Link to v2: https://patch.msgid.link/20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com

Changes in v2:
- Rebased onto master (v7.4-rc1-132-g05441d697f7f).
- Dropped the "Assisted-by: LLM" trailers (not required any more).
- Applied the same ASSERT/EXPECT rules to the test code that was added
  in the meantime (cap_test.c and ns_test.c, plus new checks in
  base_test.c and trace_test.c):
  - "Assert tracefs_extract_field() results that are used": also the
    new handled_permissions check in trace.create_ruleset.
  - "Assert audit initialization in fixture setups": also the
    cap_audit, ns_audit and ns_proc_open fixtures.
  - "Assert audit_count_records() before using its result": also in
    cap_test.c and ns_test.c.
  - "Use ASSERT for syscall failures before errno checks": also in
    cap_test.c and ns_test.c.
  - "Use EXPECT for checks that later steps do not need": also the
    errno and WEXITSTATUS() checks in cap_test.c and ns_test.c, and the
    errno check in base_test.c's ruleset_with_unknown_permission.
- Dropped the note about depending on Wang Yan's snprintf() fix, which
  has landed as commit 8e4c736cffdd ("selftests/landlock: Fix snprintf
  truncation checks in test files").
- Link to v1: https://patch.msgid.link/20261008142604.39107-2-gnoack3000@gmail.com

To: Mickaël Salaün <mic@digikod.net>
To: Günther Noack <gnoack@google.com>
To: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Günther Noack (27):
      selftests/landlock: Propagate grandchild failures in unix_scoping
      selftests/landlock: Propagate EXPECT failures from forked children
      selftests/landlock: Check the thread result in audit.thread
      selftests/landlock: Zero-initialize the buffer in inconsistent_attr
      selftests/landlock: Fix the openat() success check in fs_bench
      selftests/landlock: Fix the reported clock tick rate in fs_bench
      selftests/landlock: Fix the ruleset_fd check in empty_or_same_ruleset
      selftests/landlock: Handle a missing control message in recv_fd()
      selftests/landlock: Assert tracefs_extract_field() results that are used
      selftests/landlock: Assert audit initialization in fixture setups
      selftests/landlock: Assert helper results that are used afterwards
      selftests/landlock: Assert audit_count_records() before using its result
      selftests/landlock: Fix memory leak in audit_init_filter_exe()
      selftests/landlock: Make audit_message large enough for any exe filter
      selftests/landlock: Close leaked file descriptors
      selftests/landlock: Check errno for combined VERSION and ERRATA flags
      selftests/landlock: Fix SIGURG handler setup in scoped_signal_test
      selftests/landlock: Fix regex_escape() error handling in matches_log_fs_extra()
      selftests/landlock: Fix off-by-one in regex_escape()
      selftests/landlock: Fix the snprintf() error check in matches_log_fs_extra()
      selftests/landlock: Use _exit() in the named_pipe_ioctl child
      selftests/landlock: Fix messages and comments in helper programs
      selftests/landlock: Fix stale comment in audit.h
      selftests/landlock: Use ASSERT for syscall failures before errno checks
      selftests/landlock: Assert WIFEXITED() before checking the exit status
      selftests/landlock: Use EXPECT for closing FDs and stopping threads
      selftests/landlock: Use EXPECT for checks that later steps do not need

 tools/testing/selftests/landlock/audit.h           |   20 +-
 tools/testing/selftests/landlock/audit_test.c      |   56 +-
 tools/testing/selftests/landlock/base_test.c       |  192 +--
 tools/testing/selftests/landlock/cap_test.c        |   70 +-
 tools/testing/selftests/landlock/common.h          |   30 +-
 tools/testing/selftests/landlock/fs_bench.c        |    5 +-
 tools/testing/selftests/landlock/fs_test.c         | 1308 ++++++++++----------
 tools/testing/selftests/landlock/net_test.c        |   64 +-
 tools/testing/selftests/landlock/ns_test.c         |  124 +-
 tools/testing/selftests/landlock/ptrace_test.c     |   44 +-
 .../selftests/landlock/sandbox-and-launch.c        |    6 +-
 .../selftests/landlock/scoped_abstract_unix_test.c |   45 +-
 .../selftests/landlock/scoped_signal_test.c        |   23 +-
 tools/testing/selftests/landlock/scoped_test.c     |    2 +-
 tools/testing/selftests/landlock/trace_fs_test.c   |    8 +-
 tools/testing/selftests/landlock/trace_test.c      |   28 +-
 tools/testing/selftests/landlock/tsync_test.c      |   22 +-
 .../testing/selftests/landlock/wait-pipe-sandbox.c |   16 +-
 tools/testing/selftests/landlock/wait-pipe.c       |    2 +-
 19 files changed, 1054 insertions(+), 1011 deletions(-)
---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261104-selftests-refactor-4741be042e4f

Best regards,
--  
Günther Noack <gnoack3000@gmail.com>

