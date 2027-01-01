Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785568;
	b=3V755ybKQ77UZqShLmcMMaq2Cw9fXZOGon+++w/aw/vNISXdevhL8q9dmbvUd5YY9PAG
	 nKeeOJU0ZKSMXJAy44ZUBUkZaV8U5ddl8xv3torUzESBXXaAjAtHJgTkXU45T96qStil9
	 /2/6K8ltebSpWUhw5Ba3cv2HO01+7V9zsxBR6bq+lgagCKI0+L23DF7bcnrfBS+BH/dsm
	 IeiduRRoNdT0ttwXkGmyjyD9c4e88BsuRoyQxQa6HvnqP0QJGfL+bmlVWHMR8fETxLgSm
	 sfMaC22A40P7RWGN5JapYZWcugwJiqo37/FRKDi7CFyNVk5DHbH/gcE5f15ARD0xD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
	b=OLJjWXVAUowe4e5COhdHkEqWSyr7xPJF8wlooXXAUx91+GjuQgUkIBUaMtF+Qz2lmiUc
	 Rwh34Zf60Ie1syzByTeiGTh7VY1osVCnPc55BTzXokOJceAu4KVPqIwQWLofL9m1X49eE
	 VGO5Q+mhqFg9Wk88RXXvZ44VraAhh3ADtxfOIMEhd4t+0koS3wVag9m7Qn5pSnKrg4XFx
	 pmbnuFTHNkP+VtB9OA9csq5rYvGBr02qqqfGstwraM186dArXfthLqLHI0gUhvMhXSnK1
	 KgYYOBokaGUnZkq9RInjJGFTYYwExMPX7gNK7c0Wt4/W8g4bF7XReofLoBkVeSLL8hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeGmBWQK;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7693606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 06:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7693606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeGmBWQK
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so1380533a91.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 22:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785567; x=1799390367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
        b=GeGmBWQKV7WKZsppC9zWpOYv2KynVqvdR5bwzRi1gMBOmW179ayfIev5/LcoKHwcdF
         3K0bfoRQZZRmXtUxvHsn5PB644S6sq8Iik1tWo8UUEAx6FbPsirU1bORjYMnyO+VUZ/g
         syAvyY5cwt4kK5LHQ4Kv0wMUf0rvZRDbkPOLIOqTWlWexY7h4wX5Bd+yVygQaMyGAIuO
         Ffv0JBgn0tP1eU3PVYuD6rFv7Xqr76l7LolUl0gPI1JieJNP3nlroueE0naDLP0QKvKo
         DnS3Klo072l07YnJEuFUMGoAW7lqHaImEG/RNZnBAjHKfIyFP9STV8vTxVoJTyvu8+Nt
         OyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785567; x=1799390367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mka+7jiQ7bwSTgx8yti/IgVle2ReZthC2xeGcO0EvAA=;
        b=MvO/0H1p9PSm8px9ueP5JzFZg2OjAJJNxon71lQK8kUv5kCK8HQXRzQxjTeYJa/KlN
         8lpc8agATwtfHDE/ck5n8eeKH2FuJ4Kow5sWa0BJB+kVd5f3slNDQk5rlky1Ae3EmMK3
         w2IzcWJPoUMHTYNZjXg7h9qw/MHpgy5FebZHT+WuYW4W5atT+qrsZosWJ0T/JBIFiElx
         ljbh9ShhKfY9RXzTFw72YA8rCPitfcNGe6gFxkQNg5rZh2rzf1zD/GL6py7ByPZVlV/p
         j1cbpV2h8EVp1maDKqO8kNzpyQwh0UPZhxLv/jUdotuFZdgUSWkE8Qq74NhUHew6p+er
         kTEw==
X-Forwarded-Encrypted: i=1; AL+hErHhxl4Nl+qNUBO34If9YasTNGKuhqtfB1HgTky7+7vkgUjDY2VGxtaD1wKfD4UXBbYhe0+3hYSFKiroseVNdZ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaFCgNzem9YlXxCDb2McFUj4ugS9r9wLPKdDookR3agFdC3Cax
	8Lh3b5p6aEHAw5y3IT7ctFYa2rVBNOJeex2TN4RRzFGQiu5eyo521H04
X-Gm-Gg: AZFdTZe1FochgGAoo6tFMeWk8tYnpVYv1fPgHzMN5vrglAreN7/IXGqpViY5XOmK7sG
	FIUqNokpnnSJuLkwZRwtpqor1MG7Yp32bgduygKPlKpa+P7/WP2vtOa662SO5baigiWjQZPBQlr
	MT9pJ+ajYPh7ZsJz/kJS/wWAwVG2H3JBSQJlDvezMrTYmkLPnhjWLbH5XsFqhg6wAV8GSTjSIGz
	lrSS2086qC1uS3qaOISypRVnINN8eBazNQmjyZliVAQ5YiTgVPjTTkctUw12FkOqh0WKle5gqEf
	J+6WV0oyyYCseMH/PhCat0AKntN59HoyrxxnScR0oOSnmSa9Ga7q/3BW2PGOsaXWY9GmjS0cmmC
	dOF1FMfj3cJKIbonkbs3CgnEbZfih9tBiojfVSdrpqkq051maI+MwFfFj6aigdlD7HWUo2+YLMs
	xLsJZg9Y3l7ntTMwytLJOlRPlQiB4HIqc/ssTNf3po4skw89EKDuHFkI66OgNhAoEe1q3noUwJA
	Bn2/L7N4TU1A6VyxlBvMOQYUZF7mqvTBFwspaHLgR47oI0WETcOb5ZqWdODQPUgCENSfATPK9se
	tzOrSkAR6gCE42HltdPnAVZHEI+ywVxDXJK4tT9m+FrGGFRj3E7Aq4GhjHCuFyjTpqDz+R39yXm
	Lp3Me
X-Received: by 2002:a17:90b:3149:b0:3bb:fd09:9f13 with SMTP id 98e67ed59e1d1-3bbfd09a348mr20562185a91.11.1798785566900;
        Thu, 31 Dec 2026 22:39:26 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm37585983a91.0.2026.12.31.22.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:39:25 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: JT Wang <skyman-wftw@hotmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf: Accept bpf_throw() in a subprog of an async callback
Date: Fri,  1 Jan 2027 14:39:14 +0800
Message-ID: <20270101063916.3698679-1-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: JT Wang <skyman-wftw@hotmail.com>

check_unwound_value() doesn't check the thrown value in an async
callback. It looks at frame[0]->in_async_callback_fn for that.

A static subprog that is verified on its own doesn't have the frames of
its caller, so the flag is not seen. If a bpf_timer callback of a
cgroup_skb/egress program calls a subprog that throws 99, a valid
program is rejected:

  At program exit the register R1 has smin=99 smax=99 should have been in [0, 3]

The same bpf_throw() in the callback itself is accepted.

Pass the context on in call_func_on_its_own(), like it is done for
in_rcu_callback_fn. The new flag is in the join key, so a subprog that
the main program calls too is verified separately for it, and a value
that is thrown there is still checked.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: af5311c370d8 ("bpf: Make bpf_throw() cancel the program through landing pads")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
v1 -> v2, all from the review of sashiko-bot, which was right:
- v1 verified the subprog in the frames of its caller. I could reproduce
  the cost: a timer callback that reaches a throwing subprog through five
  levels of six calls each is rejected after 221195 insns. Pass the async
  callback context on instead, as suggested. The program is now accepted
  after 382 insns.
- This covers recursive subprogs too, v1 still rejected them.
- The Fixes tag should be af5311c370d8, which allowed bpf_throw() in
  callbacks.
- Add selftests for recursion and for a subprog that the main program
  calls too.

v1: https://lore.kernel.org/bpf/20270101055858.3684963-1-ewilde1311@gmail.com/

 include/linux/bpf_verifier.h |  2 ++
 kernel/bpf/verifier.c        | 11 ++++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 7a59e737e..365bc9c49 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -789,6 +789,8 @@ struct bpf_func_state {
 	 * callback and its callees run in an RCU read-side critical section.
 	 */
 	bool in_rcu_callback_fn;
+	/* the subprog is verified on its own, in the context of an async callback */
+	bool from_async_callback;
 	/* parent_id of the args that are gone when this frame returns */
 	u32 frame_id;
 	/*
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7..98e1347bc 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12250,6 +12250,14 @@ static int enter_recursion(struct bpf_verifier_env *env, struct bpf_func_state *
 static int check_held_in_leftover(struct bpf_verifier_env *env,
 				  const struct loop_stack_entry *entry);
 
+/* A subprog that is verified on its own doesn't have the frame of the async callback. */
+static bool in_async_callback(struct bpf_verifier_env *env)
+{
+	const struct bpf_func_state *frame = env->cur_state->frame[0];
+
+	return frame->in_async_callback_fn || frame->from_async_callback;
+}
+
 static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int insn_idx)
 {
 	u16 live = env->insn_aux_data[env->subprog_info[subprog].start].live_regs_before;
@@ -12269,6 +12277,7 @@ static int call_func_on_its_own(struct bpf_verifier_env *env, int subprog, int i
 	init_func_state(env, callee, BPF_MAIN_FUNC, 0, subprog);
 	/* the frame that says so is not there when the function is verified */
 	callee->in_rcu_callback_fn = in_rcu_callback(env);
+	callee->from_async_callback = in_async_callback(env);
 	for (i = BPF_REG_1; i <= BPF_REG_5; i++)
 		if (live & BIT(i))
 			callee->regs[i] = caller->regs[i];
@@ -21389,7 +21398,7 @@ static int save_aux_ptr_type(struct bpf_verifier_env *env, enum bpf_reg_type typ
  */
 static int check_unwound_value(struct bpf_verifier_env *env, int regno, const char *reg_name)
 {
-	if (env->cur_state->frame[0]->in_async_callback_fn)
+	if (in_async_callback(env))
 		return 0;
 	if (env->exception_callback_subprog &&
 	    !env->subprog_info[cur_func(env)->subprogno].in_exception_cb)
-- 
2.53.0

