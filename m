Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904511;
	b=ynToApbOhEhPag+Xt4dyBZtmoDsw2m9P/G2CN0yFi/sQTLGKLIhz4j0OvHoCReLfamJC
	 skxsrqm+Mlzt0dPbMDYW3KtExMqxLShlWzucMOX3gs6PtY/kRPu+f87I3trzYX0HuGAOJ
	 C2iXGnLbtKUWDDS+elmlWsKM8M+Y3y/NNvj+Vy2LABsr9Z5S1Ksd2wO2NHuXUWBbVHvjD
	 rUpER/zZDBurwcN7ZmU8PevRM7wjClsgm1RzUYQEZjjGJHTwnoAjQDQG+mg/t+SDc774V
	 xptUa5GyKq5xOP52nL1qCFn+0FJVYkngqF3QyR5OxXq6ngPGLBYs3guQ3/Mf2ujTSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
	b=07jT/nF6g9qzsyGiBTnWH7SZYHFZUHwtkPUuGPMM8KOrAKiwuj2xSNloJH+wAoe2jCIQ
	 1m7qOtoC/UZMRh9Fk3syBLDOiWrotQfMVgQoiCj7fNdlFKkUS+g/VP15kqY9O+IHQBP9s
	 bAqavV31JdHjLubQcV4632eTRMH3QrssUv9CXXSAfJCN15w9N1Fv/3kofcS9qOLK9DKUX
	 xntzXTS42OCtiIQRnMYk/9qwgQnFrHaYZiWs24w5+8FIkdXIAvmIWyGCaejVu9LEoHu9W
	 XCIJTLaFQY5pDckNessTb060aMVxDNpZ9Jnho5jBa4LFyZF9BDs4Ysm1o+dJk60+TCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ob6kzIzo;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0307606A6B7
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0307606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ob6kzIzo
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a104417eso2556285ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904510; x=1798509310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
        b=ob6kzIzoZH4pXxcTsaz0+fhpo37iFEmH5kxRtE+HKStrAFyuqZh+nMprTquUuk7+8R
         rgJNixfzjYpkq3chtC6Z8c9VQmgZVebULFObuHZ65o24B7iW1xgCJcJ+vzarxT5jNf12
         CBSyg2r8O1bX6zYA4/6SCq1+87WSfir4ZekIU1q7PLlMOY2Wa85J9NBWylkF1fz1EoEN
         SQdW20P0R/gx/otKbthVLqiO+purbw+B0zRvyiEifVRmxjNWJ5HFQ7P3UvsA3RAagn5h
         EvgPAJ982H1ndzjaXwcTPYIOD36P00Ao2GzAUEH9GDv1DYkFA/NI35VM0TdUDcmGeIoD
         ZdKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904510; x=1798509310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7O3+t4DeN4heYpn0H4iIoMW7A7HPFZGN5jEaTnYf5M=;
        b=ap8t5Z4FIpSK0YK9kvxwRxhtGcZ2PI4V5+DBbwnBFyn6948x0OcJm5uKuE0a7e1NNb
         mQDHuzs137OuihVq+WnOd5KOOGPhT0lmUqknIyUHZAo4qgXE+Df9O7zdR2xOGDoIP81C
         1Q4OIRU7cQmubwlaUEVOjK8h7urq6xSbDIb6KeESNPTshpI2G2BmQ91+PGfOnT9IOteQ
         6mPccin8rJ6wkzog+78ewULCIA+3CaKhxiV5urwgTjZbGnANxD0LoZo120rRKlwQFPTc
         oFuUc+JCSovSn9EMaT+QUi+ccyPIAjd5wYMV6qz8YeJ6uV3f+bPUwPGEmN1gVWvslprw
         fLNQ==
X-Forwarded-Encrypted: i=1; AL+hErE7gpIUhqpdpyQ+WG2DOTemaRso+ZOgthk1ta0YF72JUIHS2JrWUWQ0USOvgn0XXkj+4Dc+wppuZBQNdQ25nR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0PANVUWrycYI9St1ya+FL7PgdYnSzHytojx+/sTSniCaa9n4F
	Q93oEZXNgCUGjRLQ8BSUcwJMbk/2oO1261sOjT9vA57MO9fOUOk66OBf
X-Gm-Gg: AZFdTZeWYXDlfLb1kaja6lKf9f9T0V0uJNxfOWAXPmDnRun3SXv6YxvAEDiqfcAWOGP
	XzEQlj3HOaV7AXd796SeZdUgbn+imBDE8KSzAM2nJIgynpCUYgEKQyUz3p8orZMsUmyuroKhPb0
	m03wKk5NKMPaAEAoEqa/veqi9yf/8jNquRfXKtIyGeyHOPqMZtv52I+lFF5pmjpqsHTFXz8+54i
	hCokAhhIhJW0dPqulING+05ugZDmPf1A3hjZrzo3003GKy4XZF0SE/HuXbQxtPVwcDjpQbirVLB
	R0BHTTwjd/WlzShlkS7vohwY4TsXfm58XiKPVgPoPN2/7wx5tP7S+Fydkv6ez1SouKjkIfHz+el
	BmO8c2ohq34B50tRYbEZsR1lrZ8e6KXkPR99b6nQIUzchIMvy8omdwDpOwxvrLTgu9atHTFGRCi
	5G0hSDDHFiPruEXuj0wsraKTeoV7wTHkXUJutea5GD3Okhmza5RrQTCEtCGfw6SEadRwMm4orp7
	QR2tDafe+YY7F7zaaVAL3OyYaV0NQkeB4A/IutiSgPGulK7ASSEyunxRcSYquwGAytz0GqYhGbH
	4Mwodu8Bv03f3vpbT3iUxX6yozasfSjvJ2CUMOlE3eg4Ya/QnG6zaDi6bHGJqhwZu/jVcCxSMkW
	ctEelLwTdB1Ab7T0d190O3ucL2q0FDwojVrfY9WOiqg5LDhyv+MyYf7u+bjzmBgcB6+mOZ/5bq/
	+WwUY=
X-Received: by 2002:a17:903:244e:b0:2f7:3899:2b6d with SMTP id d9443c01a7336-2f765a043e9mr11867295ad.38.1797904510272;
        Mon, 21 Dec 2026 17:55:10 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:09 -0800 (PST)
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
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next v2 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
Date: Mon, 21 Dec 2026 17:54:16 -0800
Message-ID: <20261222015417.4167978-6-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222015417.4167978-1-priya13swarn@gmail.com>
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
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

A read from the stack at a variable offset gets an unknown value, unless
every byte it may read is zero. When every value stored there is a
bounded scalar, the read is rejected later:

  volatile u64 v[4];
  v[0] = x & 63; ... v[3] = (x >> 18) & 63;  *(u64 *)(r10 - 32) = r1 ...
  return table[v[y & 3]];                     r2 += r10
                                              r1 = *(u64 *)(r2 - 32)

When the read is 8 bytes and every offset it may have is the start of a
slot that holds an 8-byte spilled scalar, give the register the union of
those scalars, with scalar_union(). The result is from_unproven if any of
them is, and has not grown at a loop header yet. The scan over the
offsets is charged to the verifier's cost.

A stack pointer has a variable offset only with bypass_spec_v1 (see
sanitize_check_bounds()), so Spectre v1 needs nothing more here.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 62 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 1530c5fa113..a2ba61018ec 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4276,6 +4276,56 @@ static void mark_reg_stack_read(struct bpf_verifier_env *env,
 	}
 }
 
+/*
+ * An 8-byte read at a variable offset where every offset the pointer may
+ * have is the start of a slot that holds an 8-byte spilled scalar reads
+ * one of those scalars: give the register their union.
+ * Example: every v[k] of a u64 v[8] on the stack holds a number below 64,
+ * so v[y & 7] does too.
+ */
+static bool mark_stack_read_union(struct bpf_verifier_env *env,
+				  struct bpf_func_state *ptr_state,
+				  const struct bpf_reg_state *reg, int off,
+				  int dst_regno)
+{
+	struct bpf_verifier_state *vstate = env->cur_state;
+	struct bpf_reg_state *dst = &vstate->frame[vstate->curframe]->regs[dst_regno];
+	struct scalar acc;
+	bool found = false;
+	s64 o;
+
+	bpf_add_cost(env, reg_smax(reg) - reg_smin(reg) + 1, BPF_COST_SCAN);
+	for (o = reg_smin(reg); o <= reg_smax(reg); o++) {
+		struct bpf_stack_state *ss;
+		int slot;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		slot = -(o + off) - 1;
+		mark_stack_slot_scratched(env, slot / BPF_REG_SIZE);
+		ss = bpf_stack_slot(ptr_state, slot / BPF_REG_SIZE);
+		if (!bpf_is_spilled_scalar_reg(ss) ||
+		    bpf_spill_size(ss) != BPF_REG_SIZE)
+			return false;
+		if (found) {
+			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
+			acc.from_unproven |= scalar_of(&ss->spilled_ptr)->from_unproven;
+		} else {
+			acc = *scalar_of(&ss->spilled_ptr);
+			found = true;
+		}
+	}
+	if (!found)
+		return false;
+	acc.grew_once = false;
+	bpf_mark_reg_unknown(dst);
+	*scalar_of(dst) = acc;
+	reg_bounds_sync(dst);
+	return true;
+}
+
 static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, int i, int size,
 					enum bpf_stack_slot_type type)
 {
@@ -4484,9 +4534,10 @@ static struct bpf_reg_state *reg_state(struct bpf_verifier_env *env, int regno)
  * 'size' is assumed to be <= reg size and the access is assumed to be aligned.
  *
  * As opposed to check_stack_read_fixed_off, this function doesn't deal with
- * filling registers (i.e. reads of spilled register cannot be detected when
- * the offset is not fixed). We conservatively mark 'dst_regno' as containing
- * SCALAR_VALUE. A fixed offset gets here only for a part of a spilled
+ * filling registers, except for an 8-byte read where every offset is the
+ * start of an 8-byte spilled scalar, which gets their union, see
+ * mark_stack_read_union(). Otherwise we conservatively mark 'dst_regno' as
+ * containing SCALAR_VALUE. A fixed offset gets here only for a part of a spilled
  * pointer, see check_stack_read().
  */
 static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
@@ -4503,6 +4554,11 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
 	if (err)
 		return err;
 
+	/* A variable offset needs bypass_spec_v1, see sanitize_check_bounds() */
+	if (size == BPF_REG_SIZE &&
+	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
+		return 0;
+
 	min_off = reg_smin(reg) + off;
 	max_off = reg_smax(reg) + off;
 	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);
-- 
2.53.0

