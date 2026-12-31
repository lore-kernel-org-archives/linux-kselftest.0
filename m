Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798677354;
	b=kPR0xX0Cg0UnJaotPCZM3frys5FK+cNXDatUvFcnrs+mF8p7WLBkakENNYIfVcnMRFuV
	 f6KZK9RgpNPcZMsW72FXS3+oL5vyFJ1m2BjUmzYzhsJn+Z72n9aPeWaB84J6myVqxS9Vn
	 us7i5smPs5Gomn1hkO0EnJkrHY8LFL4qPsGhbBpi+fjQcFndNRZ3B4JT0NrvJ3M4Yfq9u
	 nMdcdnpGEWKt3yDQkK0JV9d8KG5V/TvSPfFly6DcvOH2tDZnMOdGZqbjsowALAiYcLx3K
	 eWNM/y6EdlfU/cFiL/+fZFVugcQcKryyRXHHJpF6mxDCloaQey5SMX+PY3vVePAE3qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677354;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=N04D2Cto48d1AsgjrMHUBAZiZZ8nVnst73Yzyu9iGn8=;
	b=TETd5qlzLdeDSNxdACKB3Lw7ZBpxI/Lbc0bVMOPoHLxDqJyLSCKGW+YumCBPWFTs6EOm
	 rjy/ACLA1gIoWPV+olQz5xOW5BFMvyQLisWlJcJIbXey9m3A7K/JTlY/liyX+7VE0XB4K
	 +fpahvsNOsAdQeaP2W1zmoHWW/gua+O8buDv3stDn2sN0EtMpvhOJ3r0QgSRufTANlKy6
	 LkgqCGemKUyS9nju9fgN04oWXms84rZNFveZJ67AN1jXolippJx4ddEnJcsor+0t6c/3u
	 YyWPMUOt3uqjOKxlOPrhwDr4eJlrKyCh5ikUANdFxXpqKzSI6EhkH+1EkRLnk38oQgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7TCDN4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB29606A68D;
	Thu, 31 Dec 2026 00:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7TCDN4A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798677354;
	b=Pf0UMSY413z4UgYMB//O/MYIb+Na2//X75R1fHXiDHM0Y03aUPQrCYQ2FhV2NE8hUi60
	 4QK+r4MbQiiKi5jz3JZaUNvfvgpHV4bb6MOu8WdUjXEZzS1RcjqWBjQAtBio/5p5REvDc
	 lMnU5qVQs/F06618Mc11NtF2+K6bcP+mxch+TFOTJG5yM6bQtcBw+Uuu+6Ec9NT5BteS5
	 ViLRYvrq+9RdJVMf+n0voU2DJWG6QidTSzoiModIRZTRx6C6bPXEEb1pGTvydtPrv8oTc
	 ur935TiIoPryc9skXYDLkxBpSUPrzep4sVORQeRpw/lEu1xEqLCmAYEfElTIVYp+zug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798677354;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=N04D2Cto48d1AsgjrMHUBAZiZZ8nVnst73Yzyu9iGn8=;
	b=tVILNVN06pVRJWxOCDF+B+l35VSCsGhsu2NJ+L+CHR+J9FovEfdPhnbxGG7cXhwYylWK
	 br3vHlUO4nIHcAPzGNGFzAIfhA9fVsesNhjpokAnNEF0Zedmby0NZ2zBLw8x2fSBXCIsL
	 6K1pdl71mVn+7gDNtuwKzh4dai5fyKhikrXioHm9asxrZmJvNoRMOUAts4Oc9NCOkTr7U
	 MU64HGko4Z0HpKrjlS98O7sr1Ff4sTY/JGu48TTyYpikgi87Y5asXGjtnfPqNGBVm6ZWp
	 gvA8eDJN9xKUthdAxEjD/jTi5/yOUdgu7hq68bBIrnyddOXa0R3kUnbmW/0zAsKs1SA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C9891F000DA;
	Thu, 31 Dec 2026 00:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798677354;
	bh=N04D2Cto48d1AsgjrMHUBAZiZZ8nVnst73Yzyu9iGn8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g7TCDN4ACbCACabh9mjo10BxoErA5KRnVwnIHQ0Q3nxnQw8m8ZfIdGCOMivNdjOJ6
	 MVvq4rxVmptWSX5PviVmJD6sXP/iDgj8KbRTZH9f55sEcdiUdKVuRzA/r+W3LK3He1
	 XoTrjLpa7DJeZxlsM1PKzHEn5NTqi/3INXEN/+j6OFjQ9GXMmgeJtyVODnPQ4V7EvE
	 Z22rDvEQIEkdFerymESVbSgjqPtnV+ivjzPnJBu/g4rH3tr0meQxPV0akfvVja6ArL
	 B5S4cINVZj1vxp26r+IpbvWvDT66Ch/ZBoGFrlGO9qKreNYhnVL33HhZboo/ITF8Vb
	 0/eyOxXnQNfDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1EEA58CE3;
	Thu, 31 Dec 2026 00:35:52 +0000 (UTC)
From: Alexander Arnold via B4 Relay <devnull+alexanderjarnold.icloud.com@kernel.org>
Subject: [PATCH RFC 0/3] entry/sud: add direct SYSRETQ trampoline dispatch
 mode
Date: Thu, 31 Dec 2026 00:35:52 +0000
Message-Id: <20261231-sud-trampoline-v1-0-450f07bf57c2@icloud.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGijNWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3eLSFN2SosTcgvyczLxU3VTj1ERLE2MLwxRDMyWgpoKi1LTMCrC
 B0UpBbs5KsbW1AJkDwZNlAAAA
To: Gabriel Krisman Bertazi <krisman@suse.de>, 
 Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Kees Cook <kees@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
 Elizabeth Figura <zfigura@codeweavers.com>, 
 Paul Gofman <pgofman@codeweavers.com>, x86@kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-doc@vger.kernel.org, Alexander Arnold <alexanderjarnold@icloud.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798677352; l=6461;
 i=alexanderjarnold@icloud.com; h=from:subject:message-id;
 bh=vUXDe55jk3pd/FZLWOAbeMFbJLk9yuqJwwZ1a9f33Ps=;
 b=hTpIy3Z7c3Ri1NECwbmvrpnGQeDWgq/2J/bzew5iu0iC0wHsIH4JRNOTd/BGPxVBP4KtOo2T/
 ZC+Ko7S5+g4D50tfWNpI+9+UXrnMOGCm51Z+bRfN/tfJV0YH7iNMXdc
X-Developer-Key: i=alexanderjarnold@icloud.com; a=ed25519;
 pk=tzFBo81ORhridbhPGaRQw86eHYpxfRuXgYGoQB1JCKQ=
X-Endpoint-Received: by B4 Relay for alexanderjarnold@icloud.com/default
 with auth_id=2056
X-Original-From: Alexander Arnold <alexanderjarnold@icloud.com>
Reply-To: alexanderjarnold@icloud.com

This RFC series introduces a fast-return user-space trampoline mode for
Syscall User Dispatch (SUD) on x86-64.

Motivation
==========

A lightweight user-space syscall thunk alternative to SIGSYS delivery
was discussed when SUD was originally introduced, and postponed for
later work. Today, every trapped call still delivers a SIGSYS signal,
building a full signal frame (xsave of vector registers) and requiring
an rt_sigreturn syscall (xrstor) to resume. Across architectures, this
signal round-trip makes trapped syscalls roughly 100x slower than
native Windows syscall transitions.

In discussion with Wine developers (Paul Gofman), three concrete
upstream motivations highlight why closing this gap matters:

1. Real-world Proton regressions from direct/invalid syscalls:
   Games that issue large volumes of direct syscalls (even invalid
   ones) suffer severe penalties under SIGSYS-based SUD. For example,
   "The Finals" experienced a ~120 -> 70 fps drop on Proton compared
   to only a few fps on Windows before the game reverted the behavior.
   A general kernel trampoline handles arbitrary and invalid syscalls
   without needing per-syscall user-space shortcuts.

2. Exact hardware syscall stub bytes on ARM64EC (CEF / MS Edge):
   On Wine arm64ec, ARM builds of Chromium/CEF and MS Edge currently do
   not work without sandbox-disabling workarounds because they expect
   exact syscall thunk bytes containing a real `svc #n` instruction.
   Emitting real `svc #n` instructions is not performance-feasible
   through SIGSYS today, but becomes practical with a lightweight
   trampoline dispatch mode. This RFC implements x86-64 first while
   keeping the UAPI and generic kernel hooks arch-agnostic so arm64
   can adopt the same interface in a follow-up series.

3. Future-proofing x86-64 ntdll syscall thunks:
   Wine's legacy non-SUD x64 syscall path skips emitting a real
   `syscall` instruction in ntdll thunks. As software increasingly
   validates exact syscall thunk bytes, having a low-overhead SUD
   trampoline lets Wine emit real trap instructions consistently.

Design Overview
===============

1. New prctl mode (PR_SYS_DISPATCH_TRAMPOLINE_ON = 3):
   Accepts a 48-byte arch-agnostic configuration struct specifying the
   filter flags (EXCLUSIVE or INCLUSIVE), selector pointer, per-thread
   saved_rip/saved_rflags output slots, and user-space trampoline_rip.
   Task state resets cleanly across fork(), clone(), and execve().
   PTRACE_GET_SYSCALL_USER_DISPATCH_CONFIG / SET adds an extensible
   48-byte v2 struct for CRIU checkpoint/restore while preserving the
   existing 32-byte ABI.

2. x86-64 SYSRETQ trampoline path:
   Implemented out-of-line in arch/x86/entry/sud.c. On an intercepted
   64-bit syscall, the kernel rolls back orig_ax to ax, writes the
   post-syscall return RIP and saved RFLAGS into the per-thread TLS
   control block, clears *selector = SYSCALL_DISPATCH_FILTER_ALLOW,
   clears orig_ax to -1 so pending async signals cannot corrupt
   trampoline_rip with -ERESTARTSYS (RIP -= 2), leaves sd->on_dispatch
   set so syscall_exit_work() suppresses spurious unpaired
   PTRACE_SYSCALL/audit/tracepoint exit events, and sets
   regs->ip = regs->cx = trampoline_rip and regs->r11 = saved_rflags
   so do_syscall_64() exits directly via hardware SYSRETQ with all
   syscall argument registers (RAX, R10, RDX, R8, R9) and live
   FPU/AVX/AVX-512 state intact.

3. Safety fallbacks to standard SIGSYS:
   The fast path transparently falls back to normal SIGSYS delivery
   whenever strict architectural invariants are not met:
   - Intel CET user shadow stacks enabled on the current task
   - Non-64-bit CS/SS (IA32 compat), active debugger stepping
     (TIF_SINGLESTEP / TIF_BLOCKSTEP), or TF/RF flags (does not inspect
     bit 30 of orig_ax so foreign syscall IDs are never misclassified
     as x32)
   - Non-canonical user addresses under active 4-level or 5-level
     (LA57) paging, NULL/top-guard-page straddling, or LAM tag-only NULL
     pointers on trampoline_rip, trampoline_tls, and selector_ptr

Verification & Benchmarks
=========================

- Static & compiler checks: Passes checkpatch.pl --strict with zero
  warnings or errors; builds cleanly with W=1 on both x86_64 and
  ARCH=i386.
- Selftests: Adds 6 new test cases to
  tools/testing/selftests/syscall_user_dispatch/sud_test.c covering
  parameter validation, ptrace v2 round-trips, fork/execve resets,
  live XMM0 preservation across trampoline return, and async
  SA_RESTART signal delivery. All 13/13 sud_test cases pass under
  QEMU (0 skip, 0 fail).
- Performance (QEMU TCG, 20,000 trapped NtQueryPerformanceCounter
  calls on patched Linux 7.4.0+): Drops per-call latency from
  41,302.5 ns (SIGSYS + rt_sigreturn) to 1,763.4 ns -- a 95.7%
  (23.4x) reduction, with 20,000/20,000 direct trampoline hits and
  zero rt_sigreturn calls.
- Reference consumer: An open-source evaluation runtime (~50 lines of
  assembly trampoline glue) and reproducible QEMU E2E test harness are
  available at:
  https://github.com/m1m1k4tz/open-gaming-integrity

Feedback on the arch-neutral UAPI struct layout (with an eventual arm64
backend in mind), ptrace v2 CRIU handling, and CET/LAM edge cases is
very welcome.

Signed-off-by: Alexander Arnold <alexanderjarnold@icloud.com>

---
Alexander Arnold (3):
      entry/sud: add PR_SYS_DISPATCH_TRAMPOLINE_ON core plumbing
      x86/entry: implement SUD SYSRETQ trampoline dispatch
      selftests/sud, docs: add PR_SYS_DISPATCH_TRAMPOLINE_ON tests and docs

 .../admin-guide/syscall-user-dispatch.rst          |  50 +-
 arch/x86/entry/Makefile                            |   4 +
 arch/x86/entry/sud.c                               | 122 +++++
 include/linux/syscall_user_dispatch.h              |  19 +-
 include/linux/syscall_user_dispatch_types.h        |   4 +
 include/uapi/linux/prctl.h                         |  12 +
 include/uapi/linux/ptrace.h                        |  25 +
 kernel/entry/syscall_user_dispatch.c               | 248 +++++++++-
 .../selftests/syscall_user_dispatch/sud_test.c     | 503 +++++++++++++++++++++
 9 files changed, 967 insertions(+), 20 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-sud-trampoline-e3ea94381d16

Best regards,
-- 
Alexander Arnold <alexanderjarnold@icloud.com>


