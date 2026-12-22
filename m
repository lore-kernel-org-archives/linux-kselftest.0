Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904506;
	b=klZOse1yqgCou7m7dJRJ1ByNbnvQnheDjEtQ+WI+UIVzsGarVa5ciRvX5oRgrk4QLcwg
	 GwtkefdE6Ba5ir4r9C4d3kI7meG3v7jciV3DbGKHIuKnL2NR2NErpiGbQcnlHQKa54KRG
	 d9sMdlA3DqZgn3wkcEBOEr8DlnUJtaq+bLWnFmljoXCrnNT5W0yxXzTvryDA1nqxP2YAW
	 kpF81TgpE2tVr0EcQL33xtbLXu6h3qo+xruwQTYmVwjSCD8dVu9RKNYCpRGPYwvtQzT1w
	 53f2l0zZ1qA9RfIt3xOqONbKxAFLHEX/7/HXHyV1n4hiilVVTzUe0PyN2O37DCe/iKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
	b=Mr4EzDOK5KLQAa+Pq3Wi8gZ8uh2LU2mGP7s80oXt8aJe/ubQulcQvavhws3n4rNlIGgJ
	 /N0H9eG7R9gMTyosGrsztAIf0eNPgyZWS41kQ5jeP84yl8wtnY6UCRcv0046COYtEVlIi
	 Wl+2JdIXCP8f6Gs5VoamZhJzBsvcUTqViuH7iXilQzzO0AsEmioAssbzB6FzbzF8eBZCu
	 nboHwB/kEIYlq+EnmLSMk/q8waHO9VP6knDL/UCMKunsarFbTsF3/D31jrctcSJdGHeCf
	 MyPXJ8frO5H+UoUc+VrYZjTw47KbGREAk6sY43TE2nYRndyKRYYvzlVqB2VQrC2j/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B5606A682
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1B5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3asG45u
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f776e574d7so27605ad.2
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904505; x=1798509305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=u3asG45uf1kYR5AtxHYGK3K8RgLLmRfWvRLQQbZXXRjt6T9gA+JbmQEOr5Dnrm4YNz
         DptNppb7W38pUG7Ag2Mw0kj0+U9v64ZQAu9uZmkUeSCA6qjJ8gKretNnIlKnOpSNg5Va
         Ns81pZD3dY42/bxnRaFN9W1qATKMup/fzhTEV019LV/XnoZR5M2haXVi4FlNTN/KOsiM
         NwTtwEwCB5CWK3MZ2jxcrCdKp1urPpiYgqs2Wnr0UJkhmkEn1VnaSCAwDKVkmkvR7fCx
         ZJqWrMxavaFaxnVf5mNW+K8b6HLghOp8ChnX2T4EtM6QBpTQ3+qciqNi1x3ViIyRWIpC
         ia+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904505; x=1798509305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inO/qfsMHnI1xYWWvP9TW9Ik4ShYbCUCA4pYhtLMl00=;
        b=xBs8LtG5QgaIZ7pXtNvXQFu7vseTf9JC0BIySAcaGH2GnNzv2SDpTNXQYrO652TeG5
         Z6x5fUU1SFx3gJsnqsCWuAKHFR/Z7/kDLRJDFyPltmTnxSGqOAUYgbqGh51g25xTAu/7
         joo6l7RqbcX6oaVOHXhHPqv7pgyq3o9EvN+0px3QMLAAPOSs1aqMHbHPvdPYULmk1YMY
         hmBNFHZUAoGmxwEm8GaBzre4cKqNdVw8Dt6rZH9dZlMXp8K03MgPJ9wmbPmiJ34i7qn8
         tqDFVzqD3tq9Ivdtz2m9GbVwAZoFTOU85yx6ExXo6TuPX3X4CYSZq8IMbYY+uqaoE0Zc
         pKLw==
X-Forwarded-Encrypted: i=1; AL+hErGmU4a/jqkce1MTl1Ahlypwp9pc/mhb3Dml213NOjn7oN/gbeIkQQVsJd480CcTj72yEboQJ3W1ElJDnpzX4hk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbLxh7AK5w3MFeVqiyeu6K64c4fzuStKOAIE39YnMUeaSOyjpw
	OeInuAv+Tl2msXsnpxry7hwuoS187/8D/bogH8dqTtuU8zq4bDhRQwMovgPxvD2A
X-Gm-Gg: AZFdTZcrXZTlFxIa2Y7WLUimNGtZun8VY3wYnGLBFVEEfiMb+VCGkBpo0vw2IWXzarN
	t8R4h13Lk7tM+hW/i47YO78byxHwx04OGg0coDibP+icSJ134W5/sfOid51cjKgwgYQQfxy8fAm
	Q+fsdzZGdAmt1EB+OwVyNkCxF/n59EimKqW6EAG6TpPTX6BVkQZjlZ+yg65WabNP0nL4fHphyZ5
	Yp9n0akddUGWo6JgPQrVVKxPuBJGy299INotS7eZatUtsc9Pzok3SUKsv/iNLVLURq8uObMuQxn
	xFL0nk5XkcW/ym//IvAcZyJZYQhrNUK/jrVFSpIacCeSOvrujI95k2zv84ERVFAEHd3ZLpWSx6R
	4Noa3GJ22ois9lAsO5pMWlW0c4TOwF2JXNxsm5SrmEU7yXL2vpzt1BYhMmjs7aBRfRg5K1+WpiN
	3LpJ+Qwpr1WW0koLZ8HK876DYxtM9Y/jOV3seMLIy4LvO+e7fwKwp0/9DEZLIMvpUtiW3YhCG4G
	oGF3/feq75WGxTHg3tAxKxignlA2Tl3ijZ//Q8GPua7xSx1NaVEcysp9oV467U/bkc9mBvpW+Z8
	0YayvO5NiUNkEp9k/j+kii8pwNnmkTNLKdVnSgCaVoL7RkJaSBK+UzXhxn2Pup3Tx1SZkG404EL
	pWiT+kOtrMs7uGAyzkUGv1rozbx2YzS1uh1K5pk25uFoEN4+RjWwoACAKlUY=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr4006055ad.7.1797904505522;
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:05 -0800 (PST)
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
Subject: [PATCH bpf-next v2 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 17:54:12 -0800
Message-ID: <20261222015417.4167978-2-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

A mispredicted loop exit may still call the callback with index
nr_loops, and neither bpf_loop() nor its inlined form has a barrier
there. So the index gets the range only with bypass_spec_v1.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..5a6960be605 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,25 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS. A mispredicted loop exit may still
+	 * call the callback with index nr_loops: bound the index only when
+	 * Spectre v1 need not be mitigated.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops && env->bypass_spec_v1) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0

