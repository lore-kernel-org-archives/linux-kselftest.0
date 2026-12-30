Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603520;
	b=4yyrlaKFvVlM8OJC3mrU651IToS57Tl7BHQhyTX7aVo9giSzd8YwP1tx8TNwPyrRF5zR
	 kjvLRTViXcIqUW0RhfODHIJDkQczCDWEc2otrwpkkLYYv/9vtEo4HuALP9NXTUYpYqp4e
	 wpq5JWjuKkJOtd/G/ibhYxpsTvt+nTZJR2ZCT+8FNlNWVRHAqTdHL4Zh7B94tVYQTVMS/
	 3K75roM/7FIPvIoNC+UFwJlSOxHQdUC9IeCN0Eup8T0WmD5JzXaVOGjy7XABs1yWIdARk
	 84GhFhUMQLlrAC29jeGZQ3seFksnwpHEutQi/pS5Mjnq2/QtbMZLLizDDaKTMzo4xDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
	b=QbmWt6XiUph3z9pWcjvkz0xjvjaJ/iZxnckf6aRbBwVEQthzDmolYfeP/7MQuBrMv9JO
	 58Df8ZBM4hg3a9rxR6yzIXoeg4zsiG7fvkDc8Reou+ZMiCBt2TebVuFwqzuajwRGNC5aS
	 xV48IUE6LcAhLUcM6h08UI39GDSrR/uSs2nN/o2tYjqkd4JuLK9eYoukISdWjErTuu4fj
	 reOXJ97iiiJDPcNl1O57jiOTpmXYRvM+kzQhsrAM7JSewV/QZM45o6K5E2nS2uDXHe4CR
	 WoDKCeL0KNzEILa4g7igo93zzmOx8jlnfIWFPzr6B0wbuzwNO1sz+WoQCZ/mHk0xO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/8yB7g4";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552C1606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 04:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/8yB7g4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11475867eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 20:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603519; x=1799208319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
        b=Z/8yB7g4MEPifORprZPYKjzhz9EnVvc+SCFQHHPv8uLIChHfF6YK6zNbxAcd715lHy
         2pjnowyObCNfJOi37Qgge8ViOiYS7RMsagkwQhyrCsGZJwtLS3RU+sI4COq93kxSWiNG
         FzGHPDcErK1aPzF2H/gwBDwLTxzXAuervZzaj3qUYNt73UoLnmIVaEINLk23g9oj83zb
         eRwc3ZcV90VZ9IIjzbELWNtVTKwfQ22LmqNK0k/iBL6nyhaTR938rni3AWP1ptqbIzXb
         U66PMrMdI7qYoDifv8ncnkxeTwGCCjK/EQk2YBmV4lv2Ike27cHa9JyQgpTO2Wg1L5EZ
         9bFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603519; x=1799208319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfYoGZCHBoBJfqnZNPf4Eos+0WzRlfCMZ+vCiVET3e8=;
        b=fCzkTlCCqPThKyc9SwGtJKBOvpGIrRvNQRGtvaimCRw0R4s3mOScjaNmFfj0Y3Svu4
         Kv0QCSNvoHOAhxtrdMngzgEyTC5YdcazeENn8zqsMFnKElAOtmCyeEDoomh+CIkhTKkB
         vknHtd0CEBPocV2i8QNzXMF3RsDlmUyv59kF8JNz7mC7l8IIpP3ZkJvUcvBp3ZFyXBdH
         uu9a0iAn78xsPGL4Jv0Loa+MMiR0VGHk4q1abWF0Qr9qcSJsm5YsfVVXIuvvGmmHNSse
         GNURhsH+NHBRfa43Cz398We/91LAAM2FLCUZ2LBOutVx8zKQkcmTZtzq4bUBMmHwwiOd
         H+cg==
X-Forwarded-Encrypted: i=1; AL+hErHTSKgPT8HzqbRR/8qzSr3DC13JL7KxXDjZT193fRIV8y42uVoksVvZna8yyb555n0RCibOZM5pCr9jLAYpZT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcPBhn4Ys+GKORHr4t3hGbFit2440BWVO2RUt+NIwua5fUBAH2
	2s1DEkFyE3re8xigxOAyogyJkKZAyjcEzxNHxUW+WhBfrYFZliudGvkU
X-Gm-Gg: AZFdTZdzpE5Q6beTOTMRWVeIINK8LRbPfBnTGhw3YYBT2N1OWLHTHxEhin24pyyQznI
	cgn3eH8xNGXYaHK5ZHILDwBQTxqgtyljHc1S6EPWKbatyDSpwfOHGk1MKBcGlVIzD3zdAdsIXGg
	3Mprf5Y8CNz/HzzEMWjnU8nsYDZ0ThoFDCEIKcXmr6TSfqPU91fdwEBhi92qDR3H3Ve50PsFobO
	DodmbEUzhYlZ9kMiX37bVsTlzMRnoLGrYGeTTQWj+mCR1fsy1ttWjuoBH2NThPq6+La6k3MZI/S
	6Bsmk5G7LOvSI9pP0meq450aee3+UfHdw5bfcxjGS7pLFAq18VMk0jtscwdNcwqm7XIL/dHM9C+
	cOH93KrQ/P4hH3yi4FnvrTHXHeeTfjlHFjJDps4x079p3sTYsg/Rp+1FHZPbMOJ905Kpk1Ci6io
	K0XuJnMnDTq+0e5veOHeiZZN/zGnEMxB/HMprlkiL7FtZTXW09dgy+s8fQQXASNYZ4Gis9keVjT
	+TRKLSSZuNmRAs+r9f32JdyjcvezDHqVeAoNx1x942Zib0rzGS9/JRF2tQH5LcamWEyoiQBDqFJ
	B85QWRVPfU//SPj2yF4OiDkg5RYW49GsI6cyz6VUfuO32Iic4VRDQKpq52Y0lDizLr0qqM5kvNh
	PnuxFCjngoUl2Huge3Lw+OeFI6Tn0fg==
X-Received: by 2002:a05:7300:fd09:b0:38d:185e:880 with SMTP id 5a478bee46e88-38d185e0cdemr26688764eec.25.1798603519344;
        Tue, 29 Dec 2026 20:05:19 -0800 (PST)
Received: from localhost.localdomain (177.137.5.47.net11.com.br. [177.137.5.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm55421170eec.2.2026.12.29.20.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:05:19 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	priya13swarn@gmail.com,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH bpf 1/2] bpf: Use smax for the largest offset of a memory access
Date: Wed, 30 Dec 2026 01:04:58 -0300
Message-ID: <20261230040459.1171-2-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <20261230040459.1171-1-augustocesarperin@gmail.com>
References: <20261230040459.1171-1-augustocesarperin@gmail.com>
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

Since commit 022ac0750883 ("bpf: use reg->var_off instead of reg->off for
pointers") the bounds of a pointer include the constants that were added
to it. The offset in the register can be negative while the offset of the
insn brings the access back into the object:

  r7 += -8                ; R7=map_value(ks=4,vs=800,imm=-8)
  *(u64 *)(r7 +8) = r3
  R7 unbounded memory access, make sure to bounds check any such access

The write is at offset 0. check_mem_region_access() rejects it, because
umax of -8 is above BPF_MAX_VAR_OFF. Before that commit it was accepted.

clang emits such code for a loop over an array. Built from the source
before [1], 21 of the 77 programs of Elastic's quark don't load on 7.3,
the ones for fork and exec among them. [1] masks the index to avoid this.

Use smax. smin + off was checked before and is not negative, so smax + off
is the largest offset. When smin is not negative, smax and umax are equal.
check_stack_access_within_bounds() and bpf_trim_pkt_range() use smax as
well.

The code that runs after check_mem_region_access() computes the end of the
access again, so it has to change too. With umax

- check_map_access() doesn't see a bpf_spin_lock that a variable offset
  can reach, and the program can overwrite it.
- max_ctx_offset is too small, and a syscall program can read after the
  end of its context.

max_pkt_offset and check_func_ptr_read() have the same problem.

An index that can be negative is accepted now too, e.g. -8..7 with an insn
offset of 8. The verifier already accepts this access when the 8 is added
to the register instead. Documentation/bpf/verifier.rst says that with
CAP_PERFMON only an access has to be in bounds, not the pointer.

Fixes: 022ac0750883 ("bpf: use reg->var_off instead of reg->off for pointers")
Reported-by: Swarn Priya <priya13swarn@gmail.com>
Closes: https://lore.kernel.org/bpf/20261225214850.419544-1-priya13swarn@gmail.com/
Link: https://github.com/elastic/quark/pull/360 [1]
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 kernel/bpf/verifier.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..93eba303839a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4887,26 +4887,26 @@ static int check_mem_region_access(struct bpf_verifier_env *env, struct bpf_reg_
 
 	/* If we haven't set a max value then we need to bail since we can't be
 	 * sure we won't do bad things.
-	 * If reg_umax(reg) + off could overflow, treat that as unbounded too.
+	 * If reg_smax(reg) + off could overflow, treat that as unbounded too.
 	 */
-	if (reg_umax(reg) >= BPF_MAX_VAR_OFF) {
+	if (reg_smax(reg) >= BPF_MAX_VAR_OFF) {
 		verbose(env, "%s unbounded memory access, make sure to bounds check any such access\n",
 			reg_arg_name(env, argno));
 		err = -EACCES;
 		if (bpf_diag_enabled(env))
 			proof = bpf_diag_fmt(
-				env, "the maximal bound for a memory access is %llu and exceeds maximum allowed offset of %u",
-				reg_umax(reg), BPF_MAX_VAR_OFF);
+				env, "the maximal bound for a memory access is %lld and exceeds maximum allowed offset of %u",
+				reg_smax(reg), BPF_MAX_VAR_OFF);
 		goto report_error;
 	}
 
-	err = __check_mem_access(env, reg, argno, reg_umax(reg) + off, size,
+	err = __check_mem_access(env, reg, argno, reg_smax(reg) + off, size,
 				 mem_size, zero_size_allowed);
 	if (err) {
 		verbose(env, "%s max value is outside of the allowed memory range\n",
 			reg_arg_name(env, argno));
 		if (bpf_diag_enabled(env)) {
-			max_start = (s64)reg_umax(reg) + off;
+			max_start = reg_smax(reg) + off;
 			max_end = max_start + size;
 			proof = bpf_diag_fmt(
 				env, "the maximal bound for a memory access is %lld: start %lld + access_size %d, beyond object_size %u",
@@ -5253,7 +5253,7 @@ static int check_map_access(struct bpf_verifier_env *env, struct bpf_reg_state *
 	rec = map->record;
 	/* If any part of a field can be touched by load/store, reject this program. */
 	for (i = btf_record_first_field(rec, reg_smin(reg) + off);
-	     i < rec->cnt && rec->fields[i].offset < reg_umax(reg) + off + size; i++) {
+	     i < rec->cnt && rec->fields[i].offset < reg_smax(reg) + off + size; i++) {
 		struct btf_field *field = &rec->fields[i];
 		u32 p = field->offset;
 
@@ -5351,14 +5351,14 @@ static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_stat
 		return err;
 
 	/* __check_mem_access has made sure "off + size - 1" is within u16.
-	 * reg_umax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
+	 * reg_smax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
 	 * otherwise find_good_pkt_pointers would have refused to set range info
 	 * that __check_mem_access would have rejected this pkt access.
-	 * Therefore, "off + reg_umax(reg) + size - 1" won't overflow u32.
+	 * Therefore, "off + reg_smax(reg) + size - 1" won't overflow u32.
 	 */
 	env->prog->aux->max_pkt_offset =
 		max_t(u32, env->prog->aux->max_pkt_offset,
-		      off + reg_umax(reg) + size - 1);
+		      off + reg_smax(reg) + size - 1);
 
 	return 0;
 }
@@ -5450,7 +5450,7 @@ static int check_ctx_access(struct bpf_verifier_env *env, int insn_idx, struct b
 		err = __check_ptr_off_reg(env, reg, argno, fixed_off_ok);
 	if (err)
 		return err;
-	off += reg_umax(reg);
+	off += reg_smax(reg);
 
 	err = __check_ctx_access(env, insn_idx, off, access_size, t, info);
 	if (err)
@@ -7687,7 +7687,7 @@ static u32 count_read_offsets(struct tnum offs, u64 min_off, u64 max_off, u32 li
 static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_state *reg, int off,
 			       int size, int value_regno)
 {
-	u64 min_off = reg_umin(reg) + off, max_off = reg_umax(reg) + off;
+	u64 min_off = reg_smin(reg) + off, max_off = reg_smax(reg) + off;
 	struct tnum offs = tnum_add(reg->var_off, tnum_const(off));
 	struct bpf_reg_state *regs = cur_regs(env);
 	struct bpf_map *map = reg->map_ptr;
-- 
2.98.0

