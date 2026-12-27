Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395726;
	b=PnY62XgQM/Y9PN1MbE2CGgFm/UsIK3qReQ6KovzmTNcqW9ojMI3J1o410ZLUCkUDgFIK
	 Xng+ATVbTgJY9W+lSfdLfBNkcZThXGT0GSJIfirviEdCfKszrg4FR0d+1AqI+ztZgFiwm
	 LXRcJ157x/nfwsl8Lr9AinX4gH07sLpHfbq2saWjQe+YI2doRlYf43fYelZsCu9UM1cNq
	 Wps93byeKldaYtzd7P4olPAUYKf9Q2i7ZyCq9bOJtYGfUTSl2suXu2CSTUmQjON5VMoik
	 B8xufHiao1bq4AvNYrWQXuP1RAIEif0iPGYoeKvn3ky5HEoRq9591MrJ3V36d/VPz8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395726;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DGcGC/xCRI//eyI6FIg1eWSF0oOzLq7DZoNQ5A3IXNA=;
	b=Aq/HU5Ycflvx5aMtzQWka5KH9RsllCNdFLAyu8vjs04MJBC0wDlDreD/yRiuKxilMLJc
	 KHfYtp2s1PL7asgS1I7JwNJwRmIk3qXllXG7Uf6by+X+d6PVZ4E1qBJpLrt5Gb9l7wZHw
	 OIBu2eolTOPlpsaXaC9hl3/vzR63ixsZbF5U9dFFCa/+sBWphuTzO1uTJ7kXxqIEPchEz
	 j/+lG5ZAoIrjB7v6TZzzysvPmOY5fML2uYV0Db90QMpDNVXDYBpywZpM47va5uGe+FQoi
	 89ZHQdgzPFkgBHRNwJDQtUKfgMRP4RWm9vJ1LDPgc9MZDSEgzRDe/OXUCrCaitIczcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LByio+hX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBFF606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 18:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LByio+hX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798395725;
	b=OaAnD3cN0b9qqgFpFa07dkP9za53MeWTzsabGDoD89ZRYUmRObmtuo7eWkTVeXGmxEdv
	 ndV6h5PzcA2fOKEENBuTNZaQezrOMuz20qzOs/0ZxaCoFPIKH4/HSlWQ4Wim/IVHRazc4
	 fhFFGjpi8K5VW3Pm7Qiz1qbcUzsBljV4mYvjyuMS+ksptauRguptrqnxk6zpGWBPhP4AK
	 kZoyBPXYr7O/s3g6+ds4aWdnJjWcV0CTxQ/mF7pCWHHxU/MBHO53FZuJBEpOSlhFYCbZG
	 KFcxBihAmJ9VtzlucGF49f93493LMmSJJz66hUDuINt7scnYQtGIkjlGtZP9aWrDEZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798395725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DGcGC/xCRI//eyI6FIg1eWSF0oOzLq7DZoNQ5A3IXNA=;
	b=P6FDWwVvTvGyinKgazffZJf1EdPsvG7bBUaWHFtABb0ssVr6ZGIi4+lsoRXdagtAk26J
	 kylE+KTDIucZnq7GUYUtZMpsZnVeY1WwegclMHAIB9mEoAffRpIF1DQkyGbF/oyuiDzKU
	 pjMV/q2ot0kHxM951YV5bIc+l+y4VXu8eOZhEfdoDdf/wWXnuTVSyR8JkL2QeYZxUApQI
	 bJ4S3ZJhWT2eKOUD/GULjxhl82Fq+tD4RZJJ4wpXsvJv/0EAOwPjlSVWiVHWOHnD5GUhG
	 HaWhlkdVYcOHzZ9eCgTkgJgyeafKR+UWoqSukgdE/tOM30WUgWa/Ld281ecq/HyxEsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F10C1F000DA;
	Sun, 27 Dec 2026 18:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798395725;
	bh=DGcGC/xCRI//eyI6FIg1eWSF0oOzLq7DZoNQ5A3IXNA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LByio+hXT2beWwzJdCDEbCNNq0SZsIGR9UAEGdIy8XmEgdatmGzpYMLlOUgxZfD+z
	 serwiA6O+UsIvJmoALucS1SdPRVkE5uoYMQzEpWW8pOrmiGAt4ZIJzvTjdp24YFO99
	 9C2N/0e83XPvBvU12hVndw2DeLu73wubUSX3mR2KyFrpBYYiHHJDIgie1++ZWpBitk
	 3VxzraZrCOpOKxpzdxJPJmxnza0cbWLbiD4w/XTBt8hheTq/1t2yULQqY7nVCrcWZT
	 VKx4enrGt9tj1pA+hnXAMLeqp81VEH+6vvTw6xN4BdtMij+j9I0D3jLYZzqChZOYmW
	 RQc2C/hIlc/uQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D700D5816A;
	Sun, 27 Dec 2026 18:22:04 +0000 (UTC)
From: SahabeAtlas via B4 Relay <devnull+sahabeatlas.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 21:21:47 +0300
Subject: [PATCH] selftests/x86: Add standalone minimal assembly debug shell
 (BLuSH)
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
Message-Id: <20261227-blush-dbg-v1-1-0c55ea5139a6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3aSc0uIM3ZSkdN20VIPEZGPTVKCogRJQfUFRalpmBdis6NjaWgD
 3tZl0WwAAAA==
X-Change-ID: 20261227-blush-dbg-fe0ac35e2270
To: shuah@kernel.org
Cc: x86@kernel.org, SahabeAtlas <sahabeatlas@gmail.com>, mingo@redhat.com, 
 bp@alien8.de, linux-kselftest@vger.kernel.org, 
 Thomas Gleixner <tglx@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798395723; l=5089;
 i=sahabeatlas@gmail.com; s=20261227; h=from:subject:message-id;
 bh=+zlf+34Sw37hW7zu4TM6aIwXnQ0cWNdPp2YkXdWI3aI=;
 b=o0crxA7vltXTxq2Z3bPuRBig+F3ClDoJjeOBO48XxyJNScrhSud2fNXFcckmPsjTv8oX8pV1A
 IRSrJMMTw5dDGBlrH6Xlp+iQ37F/KUkOFn7DX7uLKiQnUGp5Q4eYZZq
X-Developer-Key: i=sahabeatlas@gmail.com; a=ed25519;
 pk=1pHbuqxekGXJGl+Sjg6F7KBwMQ5zMcqkpW7l/fpAurs=
X-Endpoint-Received: by B4 Relay for sahabeatlas@gmail.com/20261227 with
 auth_id=2021
X-Original-From: SahabeAtlas <sahabeatlas@gmail.com>
Reply-To: sahabeatlas@gmail.com
Content-Transfer-Encoding: 7bit

From: SahabeAtlas <sahabeatlas@gmail.com>

Add a zero-dependency, standalone x86_64 assembly debug shell (BLuSH)
for quick kernel boot verification and basic runtime checks (version,
uptime, supported filesystems) without requiring libc or an initramfs.

Signed-off-by: SahabeAtlas <sahabeatlas@gmail.com>
Cc: shuah@kernel.org
Cc: tglx@linutronix.de
Cc: mingo@redhat.com
Cc: bp@alien8.de
Cc: linux-kselftest@vger.kernel.org
Cc: x86@kernel.org
---
 tools/testing/selftests/x86/BLuSH.asm | 186 ++++++++++++++++++++++++++++++++++
 tools/testing/selftests/x86/Makefile  |   3 +
 2 files changed, 189 insertions(+)

diff --git a/tools/testing/selftests/x86/BLuSH.asm b/tools/testing/selftests/x86/BLuSH.asm
new file mode 100644
index 0000000..9d5cc44
--- /dev/null
+++ b/tools/testing/selftests/x86/BLuSH.asm
@@ -0,0 +1,186 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+.section .data
+prompt:
+    .ascii "BLuSH> "
+    prompt_len = . - prompt
+
+help_msg:
+    .ascii "Commands: version, fsys, uptime, help, exit\n"
+    help_len = . - help_msg
+
+unknown_msg:
+    .ascii "Unknown command. Type 'help'.\n"
+    unknown_len = . - unknown_msg
+
+fs_path:
+    .asciz "/proc/filesystems"
+
+fs_err:
+    .ascii "Failed to read /proc/filesystems\n"
+    fs_err_len = . - fs_err
+
+up_prefix:
+    .ascii "Uptime (s): "
+    up_pref_len = . - up_prefix
+
+newline:
+    .byte 10
+
+.section .bss
+    .lcomm in_buf, 64
+    .lcomm uts_buf, 390
+    .lcomm sys_buf, 112
+    .lcomm fs_buf, 512
+    .lcomm num_buf, 24
+
+.section .text
+.global _start
+
+_start:
+    movq (%rsp), %rax
+    cmpq $1, %rax
+    je .auto_selftest
+
+.main_loop:
+    movq $1, %rax
+    movq $1, %rdi
+    leaq prompt(%rip), %rsi
+    movq $prompt_len, %rdx
+    syscall
+
+    xorq %rax, %rax
+    xorq %rdi, %rdi
+    leaq in_buf(%rip), %rsi
+    movq $63, %rdx
+    syscall
+    cmpq $1, %rax
+    jle .main_loop
+
+    movl in_buf(%rip), %eax
+    cmpl $0x74697865, %eax
+    je .cmd_exit
+    cmpl $0x706C6568, %eax
+    je .cmd_help
+    cmpl $0x73797366, %eax
+    je .cmd_fsys
+    cmpl $0x69747075, %eax
+    je .cmd_uptime
+    cmpl $0x73726576, %eax
+    je .cmd_version
+
+    movq $1, %rax
+    movq $1, %rdi
+    leaq unknown_msg(%rip), %rsi
+    movq $unknown_len, %rdx
+    syscall
+    jmp .main_loop
+
+.auto_selftest:
+    call .do_version
+    call .do_uptime
+    jmp .cmd_exit
+
+.cmd_help:
+    movq $1, %rax
+    movq $1, %rdi
+    leaq help_msg(%rip), %rsi
+    movq $help_len, %rdx
+    syscall
+    jmp .main_loop
+
+.cmd_version:
+    call .do_version
+    jmp .main_loop
+
+.do_version:
+    movq $63, %rax
+    leaq uts_buf(%rip), %rdi
+    syscall
+    leaq uts_buf+130(%rip), %rsi
+    xorq %rdx, %rdx
+.v_len:
+    cmpb $0, (%rsi,%rdx)
+    je .v_print
+    incq %rdx
+    jmp .v_len
+.v_print:
+    movq $1, %rax
+    movq $1, %rdi
+    syscall
+    movq $1, %rax
+    movq $1, %rdi
+    leaq newline(%rip), %rsi
+    movq $1, %rdx
+    syscall
+    ret
+
+.cmd_uptime:
+    call .do_uptime
+    jmp .main_loop
+
+.do_uptime:
+    movq $99, %rax
+    leaq sys_buf(%rip), %rdi
+    syscall
+    movq $1, %rax
+    movq $1, %rdi
+    leaq up_prefix(%rip), %rsi
+    movq $up_pref_len, %rdx
+    syscall
+    movq sys_buf(%rip), %rax
+    leaq num_buf+22(%rip), %rdi
+    movb $10, 1(%rdi)
+    movq $10, %rcx
+.u_conv:
+    xorq %rdx, %rdx
+    divq %rcx
+    addb $'0', %dl
+    movb %dl, (%rdi)
+    decq %rdi
+    testq %rax, %rax
+    jnz .u_conv
+    incq %rdi
+    leaq num_buf+24(%rip), %rdx
+    subq %rdi, %rdx
+    movq %rdi, %rsi
+    movq $1, %rax
+    movq $1, %rdi
+    syscall
+    ret
+
+.cmd_fsys:
+    movq $2, %rax
+    leaq fs_path(%rip), %rdi
+    xorq %rsi, %rsi
+    syscall
+    cmpq $0, %rax
+    jl .fs_fail
+    movq %rax, %r8
+    xorq %rax, %rax
+    movq %r8, %rdi
+    leaq fs_buf(%rip), %rsi
+    movq $511, %rdx
+    syscall
+    movq %rax, %r9
+    movq $3, %rax
+    movq %r8, %rdi
+    syscall
+    movq $1, %rax
+    movq $1, %rdi
+    leaq fs_buf(%rip), %rsi
+    movq %r9, %rdx
+    syscall
+    jmp .main_loop
+
+.fs_fail:
+    movq $1, %rax
+    movq $1, %rdi
+    leaq fs_err(%rip), %rsi
+    movq $fs_err_len, %rdx
+    syscall
+    jmp .main_loop
+
+.cmd_exit:
+    movq $60, %rax
+    xorq %rdi, %rdi
+    syscall
diff --git a/tools/testing/selftests/x86/Makefile b/tools/testing/selftests/x86/Makefile
index 7565d2c..bb82d6c 100644
--- a/tools/testing/selftests/x86/Makefile
+++ b/tools/testing/selftests/x86/Makefile
@@ -141,3 +141,6 @@ $(OUTPUT)/avx_64: EXTRA_FILES += xstate.c
 $(OUTPUT)/apx_64: EXTRA_FILES += xstate.c
 
 $(OUTPUT)/sigframe_fpu_portability_64: CFLAGS += -mno-avx -mno-avx512f
+
+$(OUTPUT)/blush: BLuSH.asm
+	$(AS) --64 $< -o $(OUTPUT)/blush.o && $(LD) -s $(OUTPUT)/blush.o -o $@

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-blush-dbg-fe0ac35e2270

Best regards,
-- 
SahabeAtlas <sahabeatlas@gmail.com>


