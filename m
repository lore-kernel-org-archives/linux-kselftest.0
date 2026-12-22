Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960648;
	b=WYbjsYi6ua8B6/azbfmTdJsSch4NGjCK0KAWszt1tOVvWQcNQcIIS5kGDRThsCnSXqcH
	 eQsrc4reIbcjOI0/IJC8quAKFw1N03B8LiKtLI8lawXtc8VJdhDvwFyLQ3fhPpl/jaOzW
	 XRNY6OpfNQcaIm9L/rFwoxNso9QkrNEtgmcg7b1ukwpqaWoIWnvzt9YptUtG1HhnxrV+N
	 jaRBCoSzDMYDydIPTEw9qq+U5dlPmPmyLdEGWlb1t2P0d9RmjP1jWloS5Y8crLwqTpyFk
	 bnK76zoDesjb9yOmruGj6iFMzRnVAdXUqpk5sQdycUaBQgqZa/LWAnXQd7va3Zqt3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
	b=4aaunMRYyXFSYWMZ6XnpRNFeUYnuRQ31NkV73+bCDutzC9fmDJ2ykefwsyBZfSnZnE5Q
	 obhm2OTZQIygACPMbIWGcfYtovLxdZ3IG4t6kOjg67M/usuhRLu5s6Xh3n/Xj/j5jY/o0
	 YaelJjiG5Jbf6qYooSQLVaayEDbtNge9Mlhzw4IR2DsvU5wqArRyhoolNR0TVhh9b9LFL
	 F1srTZXZQL65nEM1SUs9FS58O1fOMDeZHoDs0GxhAQEoYyse835FJz/lFPaIiZD35y6K6
	 A/hMPKjge2ObGDt8gvkvXQiqyfdu18zmxuFi/M1b036j/6ClOp4Qpaw/BI4XJJdAGGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EC2606A683
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EC2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so797724f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960647; x=1798565447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=C0qLhLNCRqFivUjCSFp8MQ0R5v3UOskE0Jmelk7rKFZr3ahKD+DsODDdZO/vEoMm9N
         UwAukZzx1ROPUrArNfqqX0jmBEqto05JMYUxFInbMw2TVaR7+/qQRr+uftxgI64FkZ8K
         k7wMX6d2uA+nlFWXjex1ltJbQeQ6xNVFJ3q8P48Ir3L671GvqVHNctC2CPlDxU/cn0U6
         NqJgcHnqo9J4PRn/auoAvgr1WQ5QRUclRvpD1Ak2oO87hTBayGb9FYzXeNoLf5/mmH1d
         2zjbmw7v/3Aid7J9MO4tiaBsZHaRpig8HKVmAy8Gtso78z0zg7zPb7un87SASj5Au6kr
         a32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960647; x=1798565447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=hal9rNfgIDxwooBCeqINCahF/aliV1ZxH/BIY6pOB1bUbObad1HG21er9PRel5yTU7
         GiLs/+8qwNi3FqNOV2pvuEBZrmXwzjFz2wGKczWgj50msXNanIvAUqwihWp5/pK4QHjq
         NB0/JzNVKwiZs9SEUgIAWOU1ShTYz99LlG7x0i7EwxtSjgr4Q1NzCFDcYQUpI1U3iFBi
         sKpRjSUgmJBH45Um4O0G5oIMhRp/E8XkQNzo6jyeGG/FWD9wrGzEPID8f3Z7/eGCrJ6e
         JkgKqlGuLsfdjbrJa2wHHvrTTaRdVTp80O0xFD9O7U2KEBcKnQ8toKIFxCSO0moqTqOf
         wZ9w==
X-Forwarded-Encrypted: i=1; AL+hErGV27JOaDOuMwNd5c+ek4aqeQayE16DUJVyghMJYBSGTmR6pgCHxe0Dz1XaAWpT1wiY3hGCOQgKwtbgoLq713Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqicGEhX8QRYVpnBOMuaoEl7OiSiz6sLjJlypVmIwF9kraYBXZ
	oK2HM0U6GBYqlKGsi2RxiDdNAMTORhqtJ4Vnf24US3Lfda/e6GNsa1ha
X-Gm-Gg: AZFdTZcVbc7co6uRRpnDp7ZWlKHTiSy0yaknqsiQVDzUtUcKrUFO+8AajrVvKZq1A6a
	XAUyG9QmwtX9TQTLY3JCAyM/eeYLCnUjZaNK98apQGbhx7NjiZppzDo7WqBqxdHIrUd5Scoj3bP
	5V5hwXT/EwHjVUDoCtXvEa7lHdpc8Eu7cNuqasbvforG43uzmnpbY6O4LzbrXzmcv9ifThbDEyj
	OkGZqltfPoNi3x1DruKMBbSMMxI5Uu8UYsS2sWr9eV8LX0U0/jNVR2zJ/bJe7kH2fp85QKWuXo8
	zG9xYH5zq7bPyFtUUgs+h0ylbkvRTebRlXIV3mJq7YKPHDZKw/GAhtpLxhKbRPt9HxY2hYDAGLW
	mRkBx8ST2pNRWRu4A+rB2FyeHiSrgeeJJo0f8rM+1B8k1ba+3FscFqcki1OFK1e/C4Ah8ecWE+E
	BGCo/SBrfHkK74QsxsOdCbC6G7+W6wYzvN/AlL/f/vyZnqLJ86Y7tKM/z7ReJk0Ny3WjVfMd4c8
	Yy/VHxX+2OGkYfSdre100X4yhQtssxRgR2mFSAUZ4IbQP+kdR3DZUQ9fixoX8p4sInB3ZQdwCy+
	iMINbZPNt3mxEArrMBhtdTgsyENpDRNOiRHfQlWoCIptqvCZMBCj9wwXdTApklC0AlIsn3sFWRj
	JYzQ8nTElo7yzcACwm4aAkXEfreKfYY5Y5lsC8p2s/AbVlBIsPclIZEVJ
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr5619483f8f.24.1797960646545;
        Tue, 22 Dec 2026 09:30:46 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:30:44 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 0/2] bpf, x86: Fix IBT #CP with fexit on an IPMODIFY function
Date: Tue, 22 Dec 2026 19:30:16 +0200
Message-ID: <20261222173018.679096-1-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On x86 with IBT enforced, a fexit or fmod_ret program on a function that
also has an IPMODIFY ftrace_ops (livepatch, a kprobe with a
post_handler, fail_function) can crash the kernel with #CP: the
BPF_TRAMP_F_ORIG_STACK trampoline reaches the function with an indirect
"call *%rbx" to wherever the ftrace_ops left regs->ip, which often has
no ENDBR. Patch 1 returns to that address instead, as ftrace does. Patch
2 adds a selftest. The sequence is emitted inline like the rest of the
JIT; I am happy to move it into a .S helper if that is preferred.

Reproduce on an IBT kernel with CONFIG_FAIL_FUNCTION=y:

  ./test_progs -t fexit_fail_function   # the selftest in patch 2
  => Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
     kernel BUG at arch/x86/kernel/cet.c:133!

or by hand: attach any fexit program to __x64_sys_nanosleep, write that
name to /sys/kernel/debug/fail_function/inject, and make a nanosleep
system call.

In-tree triggers: with FineIBT, the existing livepatch_trampoline
selftest hits this in steady state, since the livepatch function's ENDBR
is poisoned: unpatched, with IBT fatal, it panics on
livepatch_cmdline_proc_show when run without the new selftest (with it,
the new selftest panics first). Also: a kprobe with a post_handler plus
fexit on the same function (every call resumes at func+9); fexit on a
livepatched function during a transition (tasks in the unpatched state
resume at func+9); an atomic-replace patch's nop functions (from reading
the livepatch code; not tested).

Testing: I did not test on IBT hardware; all runtime testing was done in
the Bochs x86 emulator with CET (cpu model tigerlake), which enforces
kernel IBT. The guest ran a mainline 7.4-rc7+ (d74658b96e25) gcc-13
kernel with CONFIG_X86_KERNEL_IBT=y, booted with ibt=warn so that faults
are counted rather than fatal. Apart from fail_function and the
livepatch sample (steady state), the cases used small out-of-tree test
modules; the transition case used a livepatch sample variant that sleeps
in the new function. One boot per configuration; counts are "Missing
ENDBR" lines in dmesg:

                                          before   after
  kprobe post_handler + fexit (2 orders)    20       0
  redirect to an ENDBR'd function + fexit   10 (*)   0
  redirect to a non-ENDBR stub + fexit      10       0
  fail_function + fexit                      5       0
  livepatch disable transition + fexit       2       0
  rmmod of an IPMODIFY user during calls   252       0
  controls (fexit only, kprobe only,
    kprobe + fentry, livepatch steady)       0       0
  indirect call to a sealed function
    (instrument positive control)            1       1

  (*) all from the calls that were not redirected (func+9); the
      redirected calls did not fault.

The same matrix with retbleed=force,stuff spectre_v2=retpoline (call
depth tracking active) gave 292 before and 0 after, and on a clang
kernel with FineIBT ("Using paranoid FineIBT CFI") 704 before and 0
after; with FineIBT the redirect to an ENDBR'd function and the
livepatch steady state also fault, since their ENDBRs are poisoned. In
those two configurations the positive control does not fire (the call
goes through a retpoline, or the CFI check fires first). On 2 vCPUs
(gcc, ibt=warn; the other matrix runs used 1) the counts matched, except
the rmmod row, which depends on timing (57 before, 0 after); the
positive control was not read there.

Stack-passed arguments: fexit_many_args (7 and 11 arguments), loaded by
a small standalone program while kprobes with post_handlers sit on the
same two functions (gcc, ibt=warn): the results are correct before and
after, with 2 "Missing ENDBR" before and 0 after. On this lockdep
kernel the attach also hits the lockdep_assert_held_once() in
bpf_tramp_ftrace_ops_func() (kernel/bpf/trampoline.c:112), identically
without this series.

BPF selftests: the new selftest plus 14 existing trampoline-related ones
(fentry_fexit, fentry_test, fentry_kprobe_shared, fexit_test,
fexit_bpf2bpf, fexit_sleep, fexit_stress, get_func_ip_test,
livepatch_trampoline, module_attach, module_fentry_shadow, tailcalls,
tracing_failure, trampoline_count), not the full test_progs. All 15
pass after the patch in every row; "Missing ENDBR" before -> after:

  gcc, ibt=warn                          2 -> 0
  gcc, ibt=warn, no lockdep              2 -> 0   (e)
  gcc, ibt=warn, call depth              2 -> 0   (c)
  gcc, IBT fatal                     panic -> 0   (a) (c)
  gcc, ibt=off                           0 -> 0
  clang FineIBT, ibt=warn                4 -> 0   (b)
  clang FineIBT, IBT fatal           panic -> 0   (d)

  (a) new selftest run alone, each of its two subtests panics; the 14
      existing tests pass (14/84)
  (b) 2 in the new selftest, 2 in livepatch_trampoline
      (livepatch_cmdline_proc_show)
  (c) also on 2 vCPUs: before and after with call depth, after only
      with IBT fatal
  (d) panics in the new selftest; the 14 existing tests without it
      also panic, in livepatch_trampoline, and so does
      livepatch_trampoline alone
  (e) PREEMPT_LAZY kernel without PROVE_LOCKING, which the other rows
      have; one tracing_failure subtest is skipped, before and after

bpf_testmod was built with two i128 kfuncs unregistered, which the local
pahole could not handle.

The patched test kernels and the new selftest were built from earlier
revisions of the two files changed here; only comments differ.
arch/x86/net/bpf_jit_comp.o builds without warnings with gcc W=1 with
CONFIG_X86_KERNEL_IBT, call depth tracking, or all mitigations each
disabled, and with clang W=0 (FineIBT config).

This was written with the help of an AI coding assistant (Claude Opus).
during work on out of tree kernel module came across a issue which AI coding
agent insisted is a bug in the kernel, and after me being convinced this
was true it did for me a full root-cause analysis and created the
initial version of those patches, which were reviewed carefully and
eventually approved by me.

Yehoshua P Wallach (2):
  bpf, x86: Do not reach the traced function via call *%rbx
  selftests/bpf: Test fexit together with fail_function

 arch/x86/net/bpf_jit_comp.c                   | 26 +++++++-
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 2 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.53.0

