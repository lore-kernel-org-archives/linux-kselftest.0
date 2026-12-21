Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895023;
	b=A7e8jH0+SoDmyFyIGLAzmE3tCGBncmSL7elDquG1hF+Ond8Dy7iMCNGewJ/dCDoFQ8j2
	 Ip7ml7XmevtkMHhPsMG+Jg5Pjvq5b7RaNMgKek6Lfoz4obNTInRCnZ3MkwQd/cgvczGA8
	 MD3f4HdUJiudHzG8AOkeXCWl/PtFT+8w5Wizb3fo0aRUuLNqkkAkukn3WCz2rudeQMGjg
	 Dn+uEnuXc83o6hNAorlDu/h3oOtl/vY2BhogIBjDJiYZZn9iIbNzsUbRq7Q90RldvZ+q8
	 9+oYPCwwan2r8I8Ue7sMrE4yOU/Mi9kU0Ir6ENN/9LwwEDokAuVRreZ/RtNAmBxCVgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
	b=B7X9rHqHWaCjmz/0MZrxjI+GyH5XoMEqznDcqvkO3Fkhf8YDQvNgHp5yDii3ekH0oQPp
	 M2amby7uSJd4lx4h304ukkQOSicmFYGjt6+iUCTiLEj4bzHHyoDv08zgB5Uv4VYYzuNEJ
	 U7DQZ3SLeS26mZ1GUzQpkpKmbSo7kWv+b+SDoJvRRN1gGSqjIltuJekyCwTf7djP9q+fi
	 oHOwhubwP1dnDG90psB/hq99fth6w/xJWQizcAXN9sY1gHmzS9xaGx0RiR9PA0naTteAt
	 vTvy8gYoL2KnzXptwKy4WyTECNxTRT2Ovwgw4ElBLHpxPqMeUf/2dbW1BOv53A+3qWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0AE606A6B7
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0AE606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so50757a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895023; x=1798499823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=nBmY4pJllvsXTlXp+QqpYN+Mmbono3lU0fkjABtD//1cyRgF7i1ntVlHMjvXxM04fc
         L2jE98F45/nYGgckbEGepOsdS/I/nsi5VkrQuTVbwml4KmvEYuETwDtPkVCO2sWgRO2N
         yTD8TR2qKTt9BryJCF3VkHduWDEfU8WQhPvbdvbPNvZYpjy69ytRec8u8tUyHOYGraN7
         qdomseg3gpIoBK1njDzgIp3bfGj1vsD8wlFppmM6KD37NE96s8pH2esc1zXtYyG4AGgO
         VPaWAYJfxTvKVO8OTNqxDuAGJMZugYjNxGUuCfh8cAv/wdVYnPQY50rvzJ/5kQttjo7g
         sNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895023; x=1798499823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=AydKL2ZbI4OP7gKyYwyqJcy9EaAcovY0HPqbA7QNA3GJxSJxEbj6a3d5AHvdOt5IM5
         2ZiWpX/TU8WpAPrsJ/MicFhsSXkYX4WbcDYrubkt6NJXBWFXLv7qCrx3FgBv217jujXX
         aOkwUx/NdJfYKLuY7LKFo/mh5CHmbKxKbX3GZMy6kjA3KkS5qdBhRq3r4W3jPaV0gHyb
         z6UtiA8MiKzbDUsgEuSIWsO9eiU9XNRud1BxspfAon6JUIcugG2ecO1q2o9acu6choMo
         3iyeoFI+j/I5rLhwjwFeyGHefwR1yV5UBGRvkoQ71/9o4rN7jzA/WGLQa36zT/hwt0Jq
         JSFQ==
X-Forwarded-Encrypted: i=1; AL+hErG1NvoGgLGAcMY+ntcFpAePbhav+Hnsj1y0gCf60xNad2Wet/qRsUsjc3q1/VI69nTb4Hur1teW0mur/hwE4S0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlkM3yZcrwIqemOttLINXsaNMa0Eb8rCJjVBdRnB7ii5uNo/AY
	0PSraTPU646HZm36Gq1z+BPGjqmJySWm9HiWk2/3pxEgQ+rzocpzJpkA
X-Gm-Gg: AZFdTZfIzD5dLZROuqV55hOymUL8e87Aokr6i7IoDsbcp+I0iHVpDm42229zQDVAEUo
	VqhbdRSwf2c5FjZV39hdWWanexXr1Wk5vbFrdKfgln2lgifST7FuH6sZyfFaF/rNzAy5F6hdoqA
	0CmGbhWbVGTfTGKaCXml/KoNQ2rvLneNt9nmxLxKUj3rZj99hzYDfwTDmv17wcUHacgGNrDtueK
	cWn9a3gZNYLd6MwM6NpqOSqZTFwrNngjkBo1EjqixuseApZFDg5O+MMmdvTOy+3xqcA5uFgbAmd
	TTzrtYVgVUZYiZqB26thX528nTv7h7Vy0XUH/dpXaiq/xJ90QgMZp8qHvBnrVXtXsqx08MNzg41
	OhWqF9umEMJ6PvvMiko1ehBEICzncymI0aBykz6VBbwhmmTcH7yg0Iqi68GJEWtQCNo+rH3wH2b
	oRA3jK2vGUvIo+5qFk33jsw8/4Tac4re8W18RZLeeanNuOWtk5/QEKMBGjGHSiOaIBGryN+h/VE
	/X6AD6jI4wVRbnOXYExJSweXau2YRRea973FbYOcWrfIhb50Z+Exk3cAiSeZr0Au5qXiTuT2e0Y
	T0MfBvCqhRj8xF605MPfrjem0r3SxsInDsVvNO2AinLthO5oU9BQ697LucHCZfBzgx8LukVMOKl
	+XDLER2gc6d9V4J/npDrUN+L5a8wGFsq8zJ7284mpnvuu2HZTSQYKrz4FFA==
X-Received: by 2002:a05:6300:218f:b0:42d:171f:6b15 with SMTP id adf61e73a8af0-430dd41b7b3mr207586637.38.1797895022862;
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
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
Subject: [PATCH bpf-next 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
Date: Mon, 21 Dec 2026 15:16:42 -0800
Message-ID: <20261221231643.4148390-6-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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
those scalars, with scalar_union().

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 49 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index bdc4fc45ce3..8281db139f3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4276,6 +4276,51 @@ static void mark_reg_stack_read(struct bpf_verifier_env *env,
 	}
 }
 
+/* An 8-byte read at a variable offset where every offset the pointer may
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
+	for (o = reg_smin(reg); o <= reg_smax(reg); o++) {
+		struct bpf_stack_state *ss;
+		int slot;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		slot = -(o + off) - 1;
+		ss = bpf_stack_slot(ptr_state, slot / BPF_REG_SIZE);
+		if (!bpf_is_spilled_scalar_reg(ss) ||
+		    bpf_spill_size(ss) != BPF_REG_SIZE)
+			return false;
+		if (found) {
+			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
+		} else {
+			acc = *scalar_of(&ss->spilled_ptr);
+			found = true;
+		}
+	}
+	if (!found)
+		return false;
+	bpf_mark_reg_unknown(dst);
+	*scalar_of(dst) = acc;
+	reg_bounds_sync(dst);
+	return true;
+}
+
 static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, int i, int size,
 					enum bpf_stack_slot_type type)
 {
@@ -4503,6 +4548,10 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
 	if (err)
 		return err;
 
+	if (size == BPF_REG_SIZE &&
+	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
+		return 0;
+
 	min_off = reg_smin(reg) + off;
 	max_off = reg_smax(reg) + off;
 	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);
-- 
2.53.0

