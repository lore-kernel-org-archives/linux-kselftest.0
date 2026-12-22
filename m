Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960674;
	b=pbUENZTmP7QY2SxCTPJsIowkitOm54I/w4l6Cii3YZSMLyo7dQJ78a1yp0D88lxhXv5x
	 7ip14C+ysRKnOVcbz4TgkAH8dwspfo6vvu//lcdbXP/BNYpUs4hyGF6Hz7Pjgg82Eamwu
	 ol1EsZc8WkQeFlU6l5z2hC/TGavIawFnTyHHGrfhtNXxczPPIjWag7jNnEuxqQ578EEYr
	 503Pnhchd4TJ5DjPZaVgGRpPJd3YEi/I8Lus+9OpmUWkWpDjBfr+SynZIHcNQWzPfa8v/
	 DakBqIry+gBv3p125LzJINtJmyqLh4opKUNBxTRI1HlE5KxDV6NtGZlfed8FUZjt36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
	b=ZJtf5WQB3+SDqcbxhxjT6SBCEsk4eXNnKGN8GYYsBRztSS/kS5GX9//czvDaWxcILeAG
	 J5jhYlTWy020lAk+R0MuDCQWLnksCGz9sW6vDR11m/3I7YUMSpvASRyN61IXYvBv09zYH
	 ceQjNykgFCSfuALAHPl/Ol1mNXwYqHtStkT7atZghmYgCfCDLH9JhfZ3t5XWftDDL79o6
	 wHTcTVKXWHdtmBBkjDsdXBOLptm6hFWKwu0/fcwRVasZ+N2y8nMRJ59YjHMuWs9lMv3zX
	 +f0iXpZ6Ce49dFqdLvEjkmYFss2e8yYBH8d3nCJUryonCrMSNNFXRQD7qieF7e3BmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFzAZqkO;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8010606A334
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8010606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFzAZqkO
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so741586f8f.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960672; x=1798565472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
        b=hFzAZqkOj5bilj82KDixNtAMtfb4T86noDCtnZTJ4JK5OvjvBM3zDnQY9dOUPZps4C
         WJvIFkBOyn6x9P0rooebusi8pe6EGLstP19YpNN3hnunhkOK1u79jZUs7G4f8vDdho68
         x8h37yeGEuMY1Tbkob3pn1KhJz9yUiqKhakIGb18kNjx0/1RGRkpM0HwEI8vYwpgOWbu
         oej5+1LokbZGmuVsSpx1/VxFAbJpgXh8vu/BcBkg35vv9kvA+kJuADJCJbEBcaP+9H8T
         NAurQUXvxn1HlW5JSrdr+mp66GXqTAd4dm6bjNCnGFE3wxp7DCppoysMi5JvMBvuIorc
         jLsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960672; x=1798565472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
        b=U572GPQCG633L+Z5pZ1VoeG7pzIMzj0wzDZClO3sW7iaaYgisYUCS/7Mdr4lTEnfOb
         Ko2cshU+H+bb/xi6IplATP3FQEukDd/x0Aum2voKVxBznmv+1B56e+XDHZXEYvcp4ops
         Dh7uczb5sTyc3UILtHgkdr7dSD1yWreXtKruOY4g1KxzxOyl4Tl7WVwxVoBJUuOhiaPn
         2ThEiNCN3ihEavzqtZ9j3hbBHKKOMc91PkU6TwiyRGIdsEwl6KxiutglDmjo9XdocFTf
         5XMHIMvpt0yiODHl3n5ZPy+spIAB+St+UzezLojgX0q1NkLfhl/RUKJAnDLsF6Qp5uBh
         JzLA==
X-Forwarded-Encrypted: i=1; AL+hErEJ6E+OMcaHdfpcKcL2J/zn6MD19JZasjME4xV1ca8XWYK1Byvab8rh58vfGGbzsq68PSxGIYttmYl0KHrJPbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXxjrm35oKYwgGIun8iJwcLmVPIQLzJ/hCXpoEdY4mMiJpl/fD
	8vLQVLqjPr3oMtjh6eELVylCjnotihfvuHgxtB7e+42QVBTYkynOAK25
X-Gm-Gg: AZFdTZdCU7BpfKL5I1IhGBr7v3SbPLItGW2nPI8PyQ03PW7oq/rSssyEgbUdelywy3D
	jFA8E9j8KZEqRF2nHl0tOsrql9ATJXq3ljkMLwskST5wmbsILrP6zqFc1tdex4RI1bQhavvoJIq
	8YCljeo3dqrVn6ZRuNc+hayoo0t8dIKnxG1HjWZDIscjdSPlc3CvySXe0TvW/ZnHR70BtDu61tk
	qlgMoVpIaus70kO6d3R3Zr9bTlfq2RRYJ/2AbGvrZmiiABpjrMlGUe7QnW4wpxjg3Olyzmx0Kot
	K7RMzUiq7WwcMFS0GsLyLnnUZ64Nn1oCf6PVyBNfsC79HxNDplx88xmljmfKzhnUewjWmRYUnhh
	SwsNU9QIwDiV5aSpAcvvp/ASSC71cXQPQa7Tuxrc3xKcS6ru1mQvOg3ApHbo4tej3OdvXUXRKW5
	DoWVMbhCvu1tIyP/JebtNot1QdUjQKatV4GhaZ3K6HnegMNsGC/XYRe2oJIT4gahpcQlhU43/vB
	SsFhBU4G6Z6Y6Jxq7UUL4BzCmZ1P4W2GNKYIx4bAIp7TGijBfM4plfV9EdezxSqqs047pFAy8/g
	8/QwQKQ4GO+pUvLumqzckAOP8nOSJBHWZMlosDMFUGb3areJUrkU4Gmo+mdOFCV9Km3dN8YW+ed
	QFVGtLcC6nchtMNJLKkQW40KYnKm/ANS2ThzQYJXW3i2gkHndZMLD9/3+
X-Received: by 2002:adf:e197:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4eff79baaa5mr7813846f8f.1.1797960672007;
        Tue, 22 Dec 2026 09:31:12 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:11 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, x86: Do not reach the traced function via call *%rbx
Date: Tue, 22 Dec 2026 19:30:17 +0200
Message-ID: <20261222173018.679096-2-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

When a fexit or fmod_ret trampoline shares a function with an IPMODIFY
ftrace_ops (livepatch, a kprobe with a post_handler, fail_function), it
is built with BPF_TRAMP_F_ORIG_STACK and calls the original function
through its own return address, i.e. wherever ftrace_regs_caller left
regs->ip:

	mov 8(%rbp), %rbx
	call *%rbx

With IBT enforced that is an indirect call to an address that is often
not a valid target:

 - func+9 (after the ENDBR and the __fentry__ call), which is where a
   kprobe post_handler leaves regs->ip, and where livepatch leaves it
   for tasks in the unpatched state during a transition and for the
   nop functions of an atomic-replace patch;
 - just_return_func, which fail_function redirects to when it injects
   an error, and which has no ENDBR;
 - with FineIBT, any redirect target, since function ENDBRs are
   poisoned.

Each such call raises #CP, which is fatal unless booted with ibt=warn.
With the first subtest added in the next patch (Bochs, emulated CET):

  Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
  kernel BUG at arch/x86/kernel/cet.c:133!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:exc_control_protection+0x122/0x130
  Call Trace:
   <TASK>
   asm_exc_control_protection+0x26/0x40
  RIP: 0010:__x64_sys_nanosleep+0x9/0xf0
   bpf_trampoline_6442538053+0x77/0x121
   __x64_sys_nanosleep+0x9/0xf0
   do_syscall_64+0x10b/0x5f0
   ...

ftrace avoids this by never branching indirectly to such an address:
it returns to it, and where nothing called it first it adds a dummy
CALL to keep the RSB balanced (ftrace_regs_caller, when it turns its
return into a call to a direct trampoline).
Do the same here. This also removes a raw indirect call that bypassed
the retpoline/ITS thunks, and accounts the call to the traced function
for call depth tracking, which the old code did not. The final RET is
always mispredicted (to the INT3); that is acceptable because
ORIG_STACK is only used while an IPMODIFY ftrace_ops shares the
function, so no direct-call fast path is kept.

Found while developing an out-of-tree module with an IPMODIFY ftrace
hook. Reproduced, without that module, in the Bochs x86 emulator with
CET (not tested on IBT hardware): with fail_function, with and without
an injected error (the selftest in the next patch), and with a kprobe
post_handler and a livepatch transition set up by small test modules.
The fix was tested against the same cases on gcc IBT, call depth
tracking and clang FineIBT kernels, with the new selftest and existing
trampoline-related BPF selftests. Without the fix, on a clang FineIBT
kernel with IBT fatal, the existing livepatch_trampoline selftest panics
the kernel when run without the new selftest.

The analysis and the patches were done with an AI coding assistant; see
the cover letter.

arm64 fixed the same problem with BTI in commit 738a96c4a8c3 ("bpf,
arm64: Fixed a BTI error on returning to patched function").

Fixes: 316cba62dfb7 ("bpf, x64: Allow to use caller address from stack")
Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
Please queue for stable. It applies to 6.12 and later as is. 6.1 and 6.6
need a small backport (6.6 has the older x86_call_depth_emit_accounting()
signature, 6.1 has no call depth tracking); I can send them.

 arch/x86/net/bpf_jit_comp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index a45668e971a4..abcd2df30f42 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -4552,8 +4552,30 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *rw_im
 		}
 
 		if (flags & BPF_TRAMP_F_ORIG_STACK) {
-			emit_ldx(&prog, BPF_DW, BPF_REG_6, BPF_REG_FP, 8);
-			EMIT2(0xff, 0xd3); /* call *rbx */
+			u8 *jmp_end;
+
+			/*
+			 * 8(%rbp) may not be a valid IBT target, so return to
+			 * it. This PUSH;RET unbalances the RSB, inject a CALL
+			 * to rebalance, like ftrace_regs_caller.
+			 */
+			x86_call_depth_emit_accounting(&prog, NULL,
+						       image + (prog - (u8 *)rw_image));
+			EMIT1_off32(0xE8, 2);		/* call 1f */
+			EMIT2(0xEB, 0);			/* jmp 2f */
+			jmp_end = prog;
+			EMIT3(0xFF, 0x75, 8);		/* 1: push 8(%rbp) */
+			EMIT1_off32(0xE8, 1);		/* call 3f */
+			EMIT1(0xCC);			/* int3 */
+			EMIT4(0x48, 0x83, 0xC4, 8);	/* 3: add $8, %rsp */
+			if (cpu_feature_enabled(X86_FEATURE_CALL_DEPTH)) {
+				/* call 3f is not accounted: no return thunk */
+				EMIT1(0xC3);		/* ret */
+				EMIT1(0xCC);		/* int3 */
+			} else {
+				emit_return(&prog, image + (prog - (u8 *)rw_image));
+			}
+			jmp_end[-1] = prog - jmp_end;	/* 2: */
 		} else {
 			/* call original function */
 			if (emit_rsb_call(&prog, orig_call, image + (prog - (u8 *)rw_image))) {
-- 
2.53.0

