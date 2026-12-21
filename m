Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861074;
	b=zHyHMjxmgvIdAlxdmJMOg3oMms6LJ6hnxx6nGRCkJ+9wHDJs1VpI4EZ065EX8axbPnGg
	 7coDdV+xHer9s0AioMyail5pGFPiCv0BjvP6iAFYsarx+uvhSmkvrLcWFffj39asLSUcz
	 hGB6dOgodXQz4y3Ah6Z7qaUd7W/JXk/LkFt8dl4sFi8gJkeyNkKU6j/drlKuxD+gj+4kL
	 useJQ8LkHJgV6ymcWfLXj4UQydc7Rv0g2Mxp/mv+QrQvphG9zYLv2FVZGQhUonroAUtVl
	 CeKJenKugSQxF6Ec1HddSAA/A/5d469p1sAkw7rhh9+4brnH0rtiZsV1mse7kkUOB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
	b=FE9usIAiBkQzmDKUH3V4cpwndHn4BsE8VTOutlCwmW7UJkmqJ+uL775PI0vgTN63V8Gu
	 uDb7snqqUsZBSi60umzIXIEovZ+1owsNwDSgS/K36jgwLexKrjoKEu2GSI6SYwGej0/f8
	 W4HqmAXL9Kyt+iHtzgtmetaB5rUvjgRbKiyoRQd48OiPnzw740DFTT/jnojFtMvLWfrYK
	 wljosIBRHAFYF6Mh3WQc7WDu/RdOmukOgX2iD82waBllNqVRQjTxS0VTnQIxhnl4auNp1
	 R6k2JGUk3uzu51/hooxblXQTedY6I9TJ6QXwF7GygOIj9pj7IDIL3oKKUO2P2h/6XvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB952606A335
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB952606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f596345d15so8811905ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 05:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861073; x=1798465873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=xp06NSQkODmKczYWue9+54ceSPIRCUa+Dd89V+HQqr/2ljlANPDjYBDYKYQ0q7vUUc
         klKOzRGUuqjA7Cs0ngtW1I8VFoWw9mJxsRXHHD4xZ40KvSe7sgjicWQ/PQZYjwn0Vd0f
         iyusk2afvxkgcu4dZsBcGzUlVGjwPO3j8OFazLf51UWzjauJBIXA/ACJU+JMucVya8d8
         iHJ3dcABPupdWWfj1RG8pLMkOh+UMWgTvqsmXclbQcn/LV735zfgHgZEkqmHN5dkjlW+
         njkwr0NZ5C5N/AIkqa99K2jR6kQ+6se09YE4nfGWzk9vs9cqwEhwWDLa+GsT/yx7fzIK
         UGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861073; x=1798465873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=tUYDoZvJGwsGyM3BMcAAnBwUp34jN29JELMeBK5OTRT/N4jpaWHME9NtzwsG2PzvXr
         adiOxSSxxI/QUMDVVA3t9a09HLITd1zCDiaqt2ndAF+3LUP7qNUD27AiK1gHYrribN8j
         06MP8MbDsaPlJKz4fqwSuBGf/+Ik4q6tEDlUtDYjLyTCeUAnYm/ufbj4EZN8/jIqeNqW
         mvRXL9t4D2V4UbJmkfDsDFjD8wy1IkRwFPLzgNUtebO9o2ki5fDf8Rr7fkPglSltl8+0
         8oifz5jJzP8WybO94IcNUKIhbX3hbBOAwpMeNwsL1How1km/9Jk3+X69n/tX9gHDi9Wu
         1lIQ==
X-Forwarded-Encrypted: i=1; AL+hErEbfkuMB7e419WzNJKJK/4alZ/he44+0N9rbHA+WreysbZyriznzrOhI7kOnwk0xJM1ks9jgiN56ynJREkgh5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLWYbfxOpEGoo1WSdThYANw0np/ffmNwFdzraO9YUOKpCVNhLZ
	Ix2LTnL2IqGZ9dNGQ1vm1f32TXOzy2T/CphwZHifHLd2HwtqUf/9J2e5
X-Gm-Gg: AZFdTZfTKLOaFpLUo1GEqQ/Jmh+H4QhezuYji0MxKjSCZpTSh1O9dT6JvWK4+Dc3Ij+
	eCTSEKMV2NgdYG37iNmUJQEdxX2sfMyYzSZVS6awNq4uS7dCTIaYwlRNmXQqormuEwBAk0BZFDu
	K3ntzgCI544lj4wKkwp9CJO0ARAyqcUnfQXPQDSzBOOFDeagHjJG78MPhEp7reuH+4dHaGQ7LVU
	a4ENVc/TvIswXCzK+JnJrEsy0UKVv1hXAzI/2rQHzfoxEn34Or1VffzbG7TAyxTavAR2vlTQPsx
	+5JoLMHV5enDBO4xiB5b4JqHO5X9y/w1EQnaUUM4rIyxts54XziPADaD958UgSSTJ1+NDxx+1P+
	P/z30W8Z8mabeAQm4QI0Qrl5aoISlKEBIJZmpXoMMnJdZpg2U6QhIT0NZs0MBJwljfplDfT9Wme
	WpTSNOuhB3qptAdkLponz+qpuL3ZpC7TDO4iNJxAzQ2AswklRdVmufo0WAnYG5hEamepZsN+hPc
	TdLy6unVuRSGvEyUw4V6Fjx6/o/6oCTeEld2Icihwb6FROd1Gr/F4GBV01SmhMOsWvvX9HoZ1Jb
	YEhpD9vnvfD5Uv6h7UYGnmtkqr5rVGLhnyNjVYqcxhxb4FpoMim2fKtom0IC5Wo/lnQlA3n+9r/
	YVaeRSreu3/2N5ufsO5Jqh+UfWHt3MQ1PEkwOyqFVuoayDIY4kFBKuBg+5b2QjjzhJykC0UvF+g
	aEpJSManAkfPHITh+M2rwY4gvhqy9wFglB5g==
X-Received: by 2002:a17:903:3888:b0:2ed:e35b:7ef with SMTP id d9443c01a7336-2f58ccae237mr57647955ad.29.1797861073153;
        Mon, 21 Dec 2026 05:51:13 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:12 -0800 (PST)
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
Subject: [RFC PATCH 0/2] perf/core: Require PTRACE_MODE_ATTACH for stack/regs sampling
Date: Mon, 21 Dec 2026 20:50:59 +0700
Message-ID: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

Hello,

While auditing perf_event_open() against Yama, I found that under default kernel.perf_event_paranoid=2 and kernel.yama.ptrace_scope=1, an unprivileged same-UID process blocked from ptrace, /proc/<pid>/mem, and process_vm_readv() can still dump up to ~64 KiB of a sibling process's live user stack and its CPU/SIMD registers via PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or PERF_SAMPLE_REGS_INTR. This happens because perf_check_permission() only checks PTRACE_MODE_READ_REALCREDS unless attr->sigtrap is set (commit 9d7a6c95f62b), and Yama only restricts PTRACE_MODE_ATTACH.

I noticed this gap was already raised in KSPP/linux#117 and mentioned by Jann Horn on-list in January 2025 without a patch proposed yet, so I put together a small RFC fix and kselftest. Patch 1 upgrades perf_check_permission() to PTRACE_MODE_ATTACH_REALCREDS for those three sample types (and updates perf-security.rst), while leaving self-profiling, descendants, PR_SET_PTRACER, basic/callchain profiling, and CAP_PERFMON unchanged; patch 2 adds a kselftest covering Yama scopes 0-2 and CAP_PERFMON.

I am sending this as an RFC without a Fixes: tag because unprivileged DWARF unwinding (such as perf record --call-graph dwarf -p <pid>) and register sampling on non-descendants under yama.ptrace_scope >= 1 will now return -EACCES, and confined SELinux/AppArmor/Smack domains without CAP_PERFMON will need attach permission. Happy to rework it based on your feedback, for instance adding a tools/perf error hint for yama.ptrace_scope or gating it differently if you prefer.

Tested on x86_64 (commit 64d0b2eb8742) in QEMU/KVM with GCC 12.2 (W=1 clean, checkpatch --strict clean): in a local reproducer, unpatched leaks the sibling stack canary, and the new kselftest fails 2/6 across 3/3 runs; patched returns -EACCES and passes 6/6 across 3/3 runs (non-x86, Clang, runtime MAC policies, and the full userspace perf suite were not tested). Per Documentation/process/generated-content.rst, AI coding assistants (Antigravity, with Claude Opus review) assisted with auditing perf_check_permission(), drafting the patches and test, and running the QEMU tests.

Link: https://github.com/KSPP/linux/issues/117

Thanks,
Elvand Lie

Elvand Lie (2):
  perf/core: Require PTRACE_MODE_ATTACH for user stack and register
    sampling
  selftests/perf_events: Add ptrace access test for stack/regs sampling

 Documentation/admin-guide/perf-security.rst   |   8 +
 kernel/events/core.c                          |  12 +
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 5 files changed, 531 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

