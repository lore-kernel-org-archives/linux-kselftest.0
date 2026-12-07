Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678574;
	b=GFJKJwZy8IFkxMBTyBFONwIFi64AVcvmGr3eGmd22Aw4Wom5dsI00hNtgvrFMCt93kkB
	 cOgpAajewQZHTq5CV+Ohg9VZpnN4Zn8QIw67AajPfZwHW3eWjleToebafOclXcmrNjcS0
	 rYZGUjzg5tlaMt3yb114WSyCNnP1hg95cPDX7AG4M788Xk0TCciMWd7UROj/t3tDOVfC5
	 ctQ2MtcAcn6uCaFMVvzAv5xvyEYWOyoWv4QqwWIjzHnt88a8wz22F7WVONGUOaDQo/Fjc
	 VTeB/TMXoEdzsbC3Saj5xl1jLy8SALW4wo1HqxotsU1GWRft2M0ASw45v9PAHXFgL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dzBzg+FqmM6rtUecZSljWo4XGyhTO3vIcw2uaf01Gng=;
	b=bvlrZRfktuiOBqJr9quAtf8HD0tlM36Hqp3OsouyrSAOZkCdUOjO0Q2v6Y2rYzXF1h6s
	 DSLK01woH/oa46WJWJbNpd0Mvo4H97TF9pqHn7MEFvwxq3QBdNzw5cXAzbCvvzPo9bzkp
	 y9xHmOdEi+91G7a5RaGm8sKl3eAHp+V+aLWhdinKSuzBCs3wNdwWryFdc6WkV7lTyzlyE
	 tX8JBFZB79N+rDiJd0GfFo65qsheH/nfPpLzAnA0Z7vcHeuzBtMn5W8RV2UO0FinrGVxN
	 Pfido188CkxPuXwHLm+K+pP4aLWefITZR4fRwbO68jofetlg4Q890DMfa3YGjJhPZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgo4aqJU;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74234606A330
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 21:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74234606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgo4aqJU
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso140960a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 13:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678574; x=1797283374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzBzg+FqmM6rtUecZSljWo4XGyhTO3vIcw2uaf01Gng=;
        b=Dgo4aqJUfsGRn67XU7xN+LLeq69c4uxx8ewiKpcsIk+WF4z2nx84G5xpG+bVYzbM3d
         Zi/XTueiiYWfyoaSOkKswNmiov+ZtVzrovEHyHr9J8QNT/c/Xr4djC+W1AFX0t0/d5A9
         Fh1817XL8IU1UpZVVi2wF+TIAxMFshkUywoVa+u7YK8xHLXYSjJxqt1rn1v09m+mOx+M
         8QdSV0WASlmXlLDXbV9QxGcS1M0pNummR1gFXNb3c7B7sdFKrzFtITnMpw9x3RMFjm6S
         jlAmsCvsFKlp5D2E8nGsmPiUv42IUpbwiShNs8Na10mrCvned8HF+a9cBRBx+0qk7bwH
         QP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678574; x=1797283374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dzBzg+FqmM6rtUecZSljWo4XGyhTO3vIcw2uaf01Gng=;
        b=flJkaz+C8fMlwy6IHZsgvjygVUqb6GXsWeh3N4+H9kLjhJlbiGXyh9hGJ70+A398Kf
         5GEOld/vhkPPN2yLZrUMlXOX9e1SQ4pDK7o9KNaSFPzsha9OkZO2n7eIuY5eO7tHcgXl
         hokrckd6HNOXINYc+ExVCQJykCMqiprh8UzU9W4YpTG0VED9QOjdXklFLAv34pBLB5+W
         uvWDCgLQvNDOpeuBPRDNWVy+U4LdpqsaWYJOg9l4k1sZ5xLPnbkqXGVkVEod6Pa7dR9N
         NDpCDVcmouqr/Ne0jOXyUMW0U8+MUWivt90ydLJjPOGpfIlcDxbGaWAAREVzI6Kj6bvJ
         zjOQ==
X-Forwarded-Encrypted: i=1; AL+hErFzAG7aDEc9TuPhx4dTcpyahzlx55Jm3ESrCmQMaSTV7L1KSvckMGZu1MbwWfiSGNd/Z2vLx6AG6XknRbKtb7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CMwzKSs63buMy7p6LYefvL8N9GeILCEXZNlpBGnF2ilsaNdzo
	vyLiPqGvCFdDnr/fpc9bQNRxXvishNHymtTrGgdGTh8EFoMDJj9oKvhL
X-Gm-Gg: AZFdTZcq01+UoU4QAersvHV0PNEi67jHUNpA9pwClbw7EV76YA8jcZ7osjIFD21YmB7
	YbkRm6rTwUPH3DbuWT1+92+2lkbEGrM4LKTpQpyVQgxOorpJEyiilzF1Tx1Xchur7OXUV0Sw/vZ
	PCJZ1SNBFdLRWbQV96liRLFcrJ8I0UhKeVKSE2zdTdR0fThy9pvgKP3bjMfXoC2A06EyTaf8eiu
	XlJ8ffHj+k7rBY9xj9u7ivVyiQJHWWVCM/AwyMxWdHRigK+ir8ykOHglMAEMP9PO8J0b8M7DSqO
	QiP2Mi6k8A7ghrIPn6KJdUjH2UACRqYrlbVAeXl7I+9JGRADDlpyrgcrp7QllZGl8vfHXDeTUZx
	HopTHDnXM/vXj2p8qDve4Z1vjJfU2Mt1xnh/IGnHH83ueFCZZF0//ShoVWL7y6sHXmDI/t7i1ST
	sUy9j5DAxwOb1mFfTxvcAyrOH2CNiHE6GcCiPX3xDP1Zrz5/595Jw246f6cwkUUsWjMi2cxoxEB
	nyVzKXGaRGgd6UOdlaeHsfbGxedjFFpApg5diyYMMEF318qOajucM0cAeqoW+ttO7CbJpHjr9sX
	cNNxEN+vsVLzA8EtbLf2SDqfc9ixjW4VDYlttnvInqJPdwjUMa62pUL15eN/x4vMDVvUNCinHC0
	kwa93Gsm3D8JAf/1QjOfx0pbi9ZLr01dkptbs+NFuUg==
X-Received: by 2002:a05:6a21:2d90:b0:3fa:a6a8:1cfb with SMTP id adf61e73a8af0-41ac544ebb9mr445419637.26.1796678573707;
        Mon, 07 Dec 2026 13:22:53 -0800 (PST)
Received: from EECS-EME049-L01.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm5423195a12.15.2026.12.07.13.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:22:53 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [RFC PATCH bpf-next 2/4] bpf: Track 4-byte spills into the half of a slot closer to FP
Date: Mon,  7 Dec 2026 13:22:25 -0800
Message-ID: <20261207212227.1207691-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207212227.1207691-1-priya13swarn@gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com>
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

Only a spill at the start of an 8-byte stack slot is tracked. A 4-byte
store into the other half, closer to FP, makes that half STACK_MISC, so
a bounded value stored there is unknown when it is loaded back:

  r6 = 0
  *(u64 *)(r10 - 8) = r6
  w1 = 3
  *(u32 *)(r10 - 4) = r1
  r2 = *(u32 *)(r10 - 4)    ; R2 is unknown, though it is 3

Compilers that put two 32-bit variables in one slot produce such code.
The selftest "Spill and refill a u32 const scalar at non 8byte aligned
stack addr.  Offset to skb->data" expects a safe program to be rejected
for this reason.

On little endian, the half closer to FP holds the high 32 bits of the
slot. When the other half holds the low 32 bits of a 4 or 8-byte scalar
spill, make a 4-byte scalar store into the half closer to FP an 8-byte
scalar spill of both halves, read back by the previous patch. The slot
is not a copy of the stored register, so its equation is forgotten.

Two cases are left as they are:
- When the half farther from FP holds no spill (STACK_MISC, for
  instance), the slot could become a spill whose low 32 bits are
  unknown. A spill compares less easily than STACK_MISC when states are
  pruned, and we have no program that needs it.
- A 4-byte store into the half farther from FP keeps a 4-byte spill and
  its equation, and the other half is still lost. Keeping it would make
  the slot differ from the stored register, so its equation would have
  to be forgotten.

Selftests whose expectation changes on little endian:
- "Spill and refill a u32 const scalar at non 8byte aligned stack addr.
  Offset to skb->data" succeeds.
- write_over_high_half_read_all is still rejected, now with a known
  range: "value -4294967296 makes fp pointer be out of bounds".

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                         | 60 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_equations.c  | 14 +++++
 .../selftests/bpf/progs/verifier_spill_fill.c | 11 +++-
 3 files changed, 82 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 28b90c9af60..369d92590ce 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4014,6 +4014,63 @@ static void scalar_from_halves32(struct scalar *s, struct tnum lo, u32 lo_min,
 	scalar_bounds_sync(s);
 }
 
+/*
+ * The low 32 bits of a 4 or 8-byte scalar spill: on little endian, the half
+ * of the slot farther from FP.
+ */
+static bool stack_low_half32(const struct bpf_stack_state *ss, struct tnum *t,
+			     u32 *min, u32 *max)
+{
+	int spill = bpf_is_spilled_scalar_reg(ss) ? bpf_spill_size(ss) : 0;
+
+	if (spill != BPF_REG_SIZE && spill != BPF_REG_SIZE / 2)
+		return false;
+	scalar_half32(scalar_of(&ss->spilled_ptr), false, t, min, max);
+	return true;
+}
+
+/*
+ * On little endian, a 4-byte scalar store into the half of a slot closer to
+ * FP sets the high 32 bits of the slot. When the low 32 bits are those of a
+ * scalar spill, the slot becomes an 8-byte scalar spill of both: otherwise
+ * the stored value would be lost, as only a spill at the start of a slot is
+ * tracked. The slot is not a copy of the stored register, so its equation
+ * is forgotten.
+ */
+static bool stack_write_high_half32(struct bpf_verifier_env *env,
+				    struct bpf_func_state *state, int off, int spi,
+				    struct bpf_reg_state *reg, struct bpf_insn *insn)
+{
+	struct bpf_stack_state *ss = bpf_stack_slot(state, spi);
+	bool stores_scalar = reg ? reg->type == SCALAR_VALUE : is_bpf_st_mem(insn);
+	struct tnum hi, lo;
+	u32 hi_min, hi_max, lo_min, lo_max;
+	struct bpf_reg_state *tmp_reg;
+
+	if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) || !env->bpf_capable || !stores_scalar)
+		return false;
+	if (!(off % BPF_REG_SIZE) || !stack_low_half32(ss, &lo, &lo_min, &lo_max))
+		return false;
+
+	if (reg) {
+		scalar_half32(scalar_of(reg), false, &hi, &hi_min, &hi_max);
+	} else {
+		hi = tnum_const((u32)insn->imm);
+		hi_min = (u32)insn->imm;
+		hi_max = hi_min;
+	}
+	tmp_reg = &env->fake_reg[0];
+	memset(tmp_reg, 0, sizeof(*tmp_reg));
+	tmp_reg->type = SCALAR_VALUE;
+	scalar_from_halves32(scalar_of(tmp_reg), lo, lo_min, lo_max, hi, hi_min, hi_max);
+	scalar_of(tmp_reg)->from_unproven = (reg && scalar_of(reg)->from_unproven) ||
+					    scalar_of(&ss->spilled_ptr)->from_unproven;
+	save_register_state(env, state, spi, tmp_reg, BPF_REG_SIZE);
+	bpf_equations_forget_xreg(env, env->cur_state,
+				  bpf_xreg(state->frameno, bpf_spi_to_xreg(spi)));
+	return true;
+}
+
 /* check_stack_{read,write}_fixed_off functions track spill/fill of registers,
  * stack boundary and alignment are checked in check_mem_access()
  */
@@ -4075,6 +4132,9 @@ static int check_stack_write_fixed_off(struct bpf_verifier_env *env,
 		return err;
 
 	mark_stack_slot_scratched(env, spi);
+	if (size == BPF_REG_SIZE / 2 &&
+	    stack_write_high_half32(env, state, off, spi, reg, insn))
+		return 0;
 	if (reg && !(off % BPF_REG_SIZE) && reg->type == SCALAR_VALUE && env->bpf_capable) {
 		save_register_state(env, state, spi, reg, size);
 	} else if (!reg && !(off % BPF_REG_SIZE) && is_bpf_st_mem(insn) &&
diff --git a/tools/testing/selftests/bpf/progs/verifier_equations.c b/tools/testing/selftests/bpf/progs/verifier_equations.c
index 21a30e6c9b3..6d6824248e3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_equations.c
+++ b/tools/testing/selftests/bpf/progs/verifier_equations.c
@@ -590,12 +590,26 @@ INDEX_TEST(write_over_high_half_of_spill, 8, 7,
 	"r7 = *(u32 *)(r10 - 128);")
 #endif
 
+/*
+ * On little endian the store makes the slot a spill of r6 | 0xffffffff << 32,
+ * so the read gives a known out-of-bounds range. On big endian the slot holds
+ * unknown bytes.
+ */
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+ONE_TEST(write_over_high_half_read_all,
+	 __failure __msg("makes fp pointer be out of bounds"), 8,
+	"r6 &= 7;"
+	"*(u64 *)(r10 - 128) = r6;"
+	"*(u32 *)(r10 - 124) = -1;"
+	"r7 = *(u64 *)(r10 - 128);")
+#else
 ONE_TEST(write_over_high_half_read_all,
 	 __failure __msg("math between fp pointer"), 8,
 	"r6 &= 7;"
 	"*(u64 *)(r10 - 128) = r6;"
 	"*(u32 *)(r10 - 124) = -1;"
 	"r7 = *(u64 *)(r10 - 128);")
+#endif
 
 ONE_TEST(write_into_low_half_of_spill, BAD_WRITE, 8,
 	"r6 &= 7;"
diff --git a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
index 56a316d787a..13b2d7468a9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spill_fill.c
@@ -358,7 +358,12 @@ l0_%=:	r0 = 0;						\
 
 SEC("tc")
 __description("Spill and refill a u32 const scalar at non 8byte aligned stack addr.  Offset to skb->data")
+/* On little endian a 4-byte spill into the half of a slot closer to FP is tracked */
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+__success __retval(0)
+#else
 __failure __msg("invalid access to packet")
+#endif
 __naked void addr_offset_to_skb_data(void)
 {
 	asm volatile ("					\
@@ -369,11 +374,11 @@ __naked void addr_offset_to_skb_data(void)
 	*(u32*)(r10 - 4) = r4;				\
 	r4 = *(u32*)(r10 - 4);				\
 	r0 = r2;					\
-	/* r0 += r4 R0=pkt R2=pkt R3=pkt_end R4=umax=U32_MAX */\
+	/* r0 += r4 R0=pkt R2=pkt R3=pkt_end R4=20 (little endian) */\
 	r0 += r4;					\
-	/* if (r0 > r3) R0=pkt,umax=U32_MAX R2=pkt R3=pkt_end R4= */\
+	/* if (r0 > r3) R0=pkt,off=20 R2=pkt R3=pkt_end R4=20 */\
 	if r0 > r3 goto l0_%=;				\
-	/* r0 = *(u32 *)r2 R0=pkt,umax=U32_MAX R2=pkt R3=pkt_end R4= */\
+	/* r0 = *(u32 *)r2 R0=pkt,off=20,r=20 R2=pkt,r=20 R3=pkt_end R4=20 */\
 	r0 = *(u32*)(r2 + 0);				\
 l0_%=:	r0 = 0;						\
 	exit;						\
-- 
2.53.0

