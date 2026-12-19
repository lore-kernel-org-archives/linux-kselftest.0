Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655735;
	b=vjvlCX32/15ZSRs94df2+ExjADx+76PGuGNtTSP59z5L5MK6d/37PmlSMz1vgHPpMMID
	 F01dZCLI18OkRFUwHnlurO8HFC55G4BpmYtHADK6KYyeCoT/7OUaTvpNfLnUlMS7NNCgv
	 nodJJt7DAuWVuOvgYvK0OVnajlEczaBmwvUShzEkk0yVrGS96QzL9vX+q7+wi5aXgYwU7
	 QTyIgE9rvmWc4JaHldPINsPJ71F/VVGasibV9uK09ArPYvX8sS16L0zv8me2gprklq55O
	 zDANdByup6xk9I8tNXivYL4GcX85JchDOusja3ynrjRrLKt5NPHNh5tJgBFqe5bZECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
	b=t92LpBf1oZdHrTN3Kj1mlVNUvF8pcydoqXUpeg3tfV1j4/K6bz9L2dNkM9mEPaX2blf+
	 L1MyZyuGkHAa69+Ilm+otFMdPUacBl1Td58sTZzXafb2TSQCUwhv5rCCXXb9O3lmBXBDD
	 8n1l53FNvoSGIXm/KsBSPjLU3tZdV+Jftd5+BqDzb6wVe4EtOwbSg0dC+Zw0T0cyzs3Jq
	 wdb0ZPc/poO9iRQlEgDfFSGMjCLA7hfAVoCu2VrVmc2B+VO/N+s2u4guTBn9ov/N/OiL6
	 jeSU9LnAOMh7O6MGBSFKLo37BWdkGZaks6qfBCx17HTXtj1gXu/+Ry6vLNANLdiVkqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkin0SK;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA21606A331
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 04:48:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkin0SK
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9a18d0f7954so852878241.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 20:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655734; x=1798260534; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
        b=lDkin0SKQ1eNpoPm9+A8FPn+psanbPJuctA+TpUDwmrvxCrTgtaR/mNALJKlNQvXJT
         WqQFc0XLdL4viMb6v+STDGvIZjBBzpKEC3b/Qv22GfbGAPM9A19CBopKDptOPqqGFVJD
         k5AnGyIitSxIziRmneiCbt70MXg+ciil6Y2pPlGd3xT2xxJAxQs7f0s5WBKKBMJCy0p6
         EB6SahR1Ihi7xJb/rIIt60yUBWFOWc4qhjZCr1hJ0Mc6qr8hYH2bLKMKc0f5xSb7vlIQ
         9kpT7QUNK/cdpqXoSId4sMYuETXKcXnXt6JymOCjRPZDQyTYypMH1i/oRMGWi+ytVthE
         azxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655734; x=1798260534;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/8VIpv42sxjwzXqENPcEUrP9T8pjyECwW2CgoyH+1A=;
        b=Yo/kHjuWCMfho+0jWmgj9JyWAdjSOgHgJAN6P2kPL6oTa3+M5dDD+oaqt2y1KeWCwf
         +aUgyOsMXo0YCVw34SWA38tTAAM0tJquH77WOZWD2kQgWC18tBzxFRh2AlYLJ9V/hOkt
         Glhq4YRoiheEPV8O0QAKFPwELsALNTnQQpoiKYiIC2ET+eec+nE3hyt7q/9aTUPpBYk7
         TdyuAVv8OIONEkVE46edh6+ieGaF79VhRPW8H7TogtygEoD0+akwhKWhbXj/03FOnyha
         NxrhgmNcXsKBOc1ai3H7VftBS5xWbEfczPodvLrXIqvr0ijyZbxuVdd9YA/fzxR2U0MH
         vc3w==
X-Forwarded-Encrypted: i=1; AL+hErFOtsIGehxMUw9uMZPKMcqHWfDAIfXP9OKU0WJ77SQlHBkfaJm7l5XK5O7hopYUDc8grrAbYvJvcLFUvf3o40I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5BilTz8qckXOdlZqiwAb1L+oSN19ZA0XgF0OSaxQBYo366HZF
	qRVyM0uhCP0a3ewLRhfVFRJDoomFZUt5pX0Px6grkCr5vkLV6A5a82sj
X-Gm-Gg: AZFdTZefWf7sWkk2hYeZrlOmy2gQNz+z3HmiyPnCS8CnOkTIBqZJ3hdC4sKy3twW9qR
	tnMIAncGLQXW0FgaSpN8UKPRsTF8FbqHaDu6AtH7OlAReGXgwkplK/d8hFW/w/cHlpRvTbgFKgC
	jUXFGap+MABkKrrSG2Mewa0CoDSMVUAYeJ27giTpeKMAXHR/GM7NmBCir5yJyKVSKYnKXBkOzB3
	76Q4QVpbFeFefGzgooAIDsnjmhWouRgGqBHuNxwox+RLui6ReQe4aVDGT8JjuBsdHvAmlvU4PU9
	DPs3YHf53kPOFqAlgWwWANc8oIZIcz94ajLqjMNZ6eZ+cAaw7cmkwx9vfhwbjLf1JdSOCTMK6xz
	3BhQhd8oF2nahMrvsrK4drikMB+mYRLIAjnNyXW1MSUF3OF/zQI/KPWFoR25vmjgsT7qynrvsNG
	HLsGMGB9PPg7ahmEO9GDLsjb8+GIy+C+zwozIVi8tJmf2EQZkaTXlW+PzlEU0EgrTu9ZUO4aYwk
	keMEVfFMkI1sDdjP47dXj3XIiXqCrjztYQyqvUE+9NxTgemMp+ttAJBL6Sk8/KwIttqT6N38Bu9
	zy+IcGJUAOZPO0SQRAK0c6+SG1Qo60OOtc0YjdOEYo/rUS+1g3Wqg66UaWlnfkbaqY+lNuNoAnn
	0gai6Vn3hEBq3IdMLLPLpkaLAjZoTonR2Te9XL+JeGJVwV/ls84x2j2w=
X-Received: by 2002:a05:6102:cca:b0:7db:23ed:23a5 with SMTP id ada2fe7eead31-7dd90982463mr146193137.15.1797655734147;
        Fri, 18 Dec 2026 20:48:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm250385137.9.2026.12.18.20.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:48:50 -0800
Message-Id: <DNOFRTY0DANQ.2U5CAKMQS3EGH@gmail.com>
To: "Vinicius Sampaio" <vldsampaio@pm.me>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <puranjay@kernel.org>,
 <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <tangyazhou518@outlook.com>,
 <shenghaoyuan0928@163.com>
Subject: Re: [RFC PATCH bpf-next 0/4] Normalize probe instructions in xlated
 dumps
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261218094419.1352408-1-vldsampaio@pm.me>
References: <20261218094419.1352408-1-vldsampaio@pm.me>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 09:44 AM Vinicius Sampaio <vldsampaio@pm.me> wrote:
> For signed probe loads, this results in malformed disassembly. For
> example, the BPF selftests report:
>
>   3: dx_41

That's worth fixing. bpftool prints BUG_ldx_41 for this insn.
Pls put the bpftool output in the commit log.

> I would particularly appreciate feedback on whether translated dumps
> should preserve this distinction for debugging purposes, or normalize
> probe atomics consistently with other probe memory accesses.

Normalize. Today the dump marks only one of these three arena accesses:

  (61) r2 = *(u32 *)(r1 +0)
  (63) *(u32 *)(r1 +0) = r2
  (e3) probe lock *(u32 *)(r1 +0) += r2

The probe modes are kernel internal. See Andrii's
commit 29fcb05bbf1a ("bpf: Undo internal BPF_PROBE_MEM in BPF insns dump").

> Should signed probe loads instead be handled directly in the
> disassembler, following the precedent established for atomics

No. bpf_insn_prepare_dump() is the right place.
The tools that can decode these insns:

  kernel  tool         fix in disasm.c  fix in syscall.c
  ------  -----------  ---------------  ----------------
  new     new bpftool  yes              yes
  new     old bpftool  no               yes
  new     other tools  no               yes
  old     new bpftool  yes              no

After patch 3 BPF_PROBE_ATOMIC and probe_pfx in disasm.c help only
the last row. Pls remove them.

>   bpf: Normalize probe atomics in xlated dumps
>   selftests/bpf: Test xlated dumps of probe atomics

Patch 3 breaks bisect. Until patch 4 zext_arena_cmpxchg32 expects:

  __xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")

That test covers opcode 0xe3. No need for arena_atomic_fetch_add32.

Patches 1 and 3 fix the same bug. Lets squash them and use one switch
instead of four ifs.

Pls respin as [PATCH bpf-next v2] with two patches: the fix and
the ldsx test. The diff below replaces patches 1, 3 and 4.

diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
index ffde0a4..9b460c0 100644
--- a/kernel/bpf/disasm.c
+++ b/kernel/bpf/disasm.c
@@ -8,7 +8,6 @@
 #include "disasm.h"
 
 /* Only defined by the non-UAPI linux/filter.h, which this file cannot use. */
-#define BPF_PROBE_ATOMIC 0xe0
 #define BPF_ATOMIC_LOCAL 0x1000
 #define BPF_CANCEL_GOTO 2
 #define BPF_CANCEL_EXIT 2
@@ -261,9 +260,7 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 				insn->imm);
 		}
 	} else if (class == BPF_STX) {
-		const char *probe_pfx = BPF_MODE(insn->code) == BPF_PROBE_ATOMIC ? "probe " : "";
-		bool atomic = BPF_MODE(insn->code) == BPF_ATOMIC ||
-			      BPF_MODE(insn->code) == BPF_PROBE_ATOMIC;
+		bool atomic = BPF_MODE(insn->code) == BPF_ATOMIC;
 
 		if (BPF_MODE(insn->code) == BPF_MEM)
 			verbose(cbs->private_data, "(%02x) *(%s *)(r%d %+d) = r%d",
@@ -280,8 +277,8 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 		else if (atomic &&
 			 (insn->imm == BPF_ADD || insn->imm == BPF_AND ||
 			  insn->imm == BPF_OR || insn->imm == BPF_XOR)) {
-			verbose(cbs->private_data, "(%02x) %slock *(%s *)(r%d %+d) %s r%d",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) lock *(%s *)(r%d %+d) %s r%d",
+				insn->code,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off,
 				bpf_alu_string[BPF_OP(insn->imm) >> 4],
@@ -291,33 +288,33 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
 			    insn->imm == (BPF_AND | BPF_FETCH) ||
 			    insn->imm == (BPF_OR | BPF_FETCH) ||
 			    insn->imm == (BPF_XOR | BPF_FETCH))) {
-			verbose(cbs->private_data, "(%02x) %sr%d = atomic%s_fetch_%s((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx, insn->src_reg,
+			verbose(cbs->private_data, "(%02x) r%d = atomic%s_fetch_%s((%s *)(r%d %+d), r%d)",
+				insn->code, insn->src_reg,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_atomic_alu_string[BPF_OP(insn->imm) >> 4],
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else if (atomic && insn->imm == BPF_CMPXCHG) {
-			verbose(cbs->private_data, "(%02x) %sr0 = atomic%s_cmpxchg((%s *)(r%d %+d), r0, r%d)",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) r0 = atomic%s_cmpxchg((%s *)(r%d %+d), r0, r%d)",
+				insn->code,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off,
 				insn->src_reg);
 		} else if (atomic && insn->imm == BPF_XCHG) {
-			verbose(cbs->private_data, "(%02x) %sr%d = atomic%s_xchg((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx, insn->src_reg,
+			verbose(cbs->private_data, "(%02x) r%d = atomic%s_xchg((%s *)(r%d %+d), r%d)",
+				insn->code, insn->src_reg,
 				BPF_SIZE(insn->code) == BPF_DW ? "64" : "",
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else if (atomic && insn->imm == BPF_LOAD_ACQ) {
-			verbose(cbs->private_data, "(%02x) %sr%d = load_acquire((%s *)(r%d %+d))",
-				insn->code, probe_pfx, insn->dst_reg,
+			verbose(cbs->private_data, "(%02x) r%d = load_acquire((%s *)(r%d %+d))",
+				insn->code, insn->dst_reg,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->src_reg, insn->off);
 		} else if (atomic && insn->imm == BPF_STORE_REL) {
-			verbose(cbs->private_data, "(%02x) %sstore_release((%s *)(r%d %+d), r%d)",
-				insn->code, probe_pfx,
+			verbose(cbs->private_data, "(%02x) store_release((%s *)(r%d %+d), r%d)",
+				insn->code,
 				bpf_ldst_string[BPF_SIZE(insn->code) >> 3],
 				insn->dst_reg, insn->off, insn->src_reg);
 		} else {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c..b958e31 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5393,15 +5393,21 @@ static struct bpf_insn *bpf_insn_prepare_dump(const struct bpf_prog *prog,
 				insns[i].imm = 0;
 			continue;
 		}
-		if (BPF_CLASS(code) == BPF_LDX && BPF_MODE(code) == BPF_PROBE_MEM) {
-			insns[i].code = BPF_LDX | BPF_SIZE(code) | BPF_MEM;
-			continue;
-		}
 
-		if ((BPF_CLASS(code) == BPF_LDX || BPF_CLASS(code) == BPF_STX ||
-		     BPF_CLASS(code) == BPF_ST) && BPF_MODE(code) == BPF_PROBE_MEM32) {
+		switch (BPF_CLASS(code) | BPF_MODE(code)) {
+		case BPF_LDX | BPF_PROBE_MEM:
+		case BPF_LDX | BPF_PROBE_MEM32:
+		case BPF_STX | BPF_PROBE_MEM32:
+		case BPF_ST | BPF_PROBE_MEM32:
 			insns[i].code = BPF_CLASS(code) | BPF_SIZE(code) | BPF_MEM;
 			continue;
+		case BPF_LDX | BPF_PROBE_MEMSX:
+		case BPF_LDX | BPF_PROBE_MEM32SX:
+			insns[i].code = BPF_LDX | BPF_SIZE(code) | BPF_MEMSX;
+			continue;
+		case BPF_STX | BPF_PROBE_ATOMIC:
+			insns[i].code = BPF_STX | BPF_SIZE(code) | BPF_ATOMIC;
+			continue;
 		}
 
 		if (code != (BPF_LD | BPF_IMM | BPF_DW))
diff --git a/tools/testing/selftests/bpf/progs/verifier_zext.c b/tools/testing/selftests/bpf/progs/verifier_zext.c
index 9fce1dd..60cfbe9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_zext.c
+++ b/tools/testing/selftests/bpf/progs/verifier_zext.c
@@ -360,7 +360,7 @@ __naked void arena_ptr(void)
  */
 SEC("socket")
 __success
-__xlated("probe r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
+__xlated("r0 = atomic_cmpxchg((u32 *)(r1 +0), r0, r2)")
 __xlated("w0 = w0")
 __naked void zext_arena_cmpxchg32(void)
 {

pw-bot: cr
