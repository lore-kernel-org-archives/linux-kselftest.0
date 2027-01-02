Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798854925;
	b=HJHLz8JprcGbBDpp2gio7245dkAbmf4nZTYdKs3HIrQPC6ZKagl7y5HPGgqPTdaJBYs1
	 SoT5Sbhha7/+lh0GCIjQ/Qqr9FP//3zqNf6mCAEF1ExMXgeV+PMx8zWtNDQKaUnh4fu05
	 aN8k20jvQEMYJUjTNjya2o1z7GKV+3SqofPCzaA8RuDEDo6O57SUmZppBppjVyJUEoxO5
	 po/PFamM7fAeyd3doQchV+r4t7lecsb5VEgcFolX6s5vbHCnSEAFc6PnWl3i+Iaqn82n0
	 Vm1VXkTS4GZlgBdv3OdBIANqquY8yT14mtIFsBn9vXW0T8Yub7gsgUQJPwPcSiTzoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798854925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
	b=5uC2QuvXrnl50lgU1HAR2JfyRJ9wr9E+T1e4hPY2r8ZlCv1/rl5DUarAqreKCc783yKX
	 A16mAOHvbxX5YAoUyNRBuPnEn/f01UHJGv1VOYxK0jTJHscxFEPtSS9IUQTLkKDqjTYlI
	 2a7dhn1QLxy2kD/f9ocAx0RELFfLBGwwj1v5C9nBEIOv3TjXCVIWVHH6otWXbapaoJY3m
	 otLW0LVAbMSBQQopduz3A7zZ7BXKsreBuJgowsGQiLDbM5fqWMQBb5PILxQwDcuYkc+En
	 gYs8iWbYewRi8cr9DDt4U8Yj6Hujvx5fySMg2lBiRNsCnrP5pINP1LX/6NBUjauJnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqAICe24;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DAF606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 01:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqAICe24
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so27312705ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 17:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798854924; x=1799459724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
        b=AqAICe24rjGmCd+GO3b9JIZEpMcke9tYwP8hlIrNETWmWyDEjvonC9rpZGCeY/FZjM
         KXpdIYPe8KQm2+tYArUCSsuqsjRmEhdJpluHk5xxQBApipAMNOQL9+FbqN0h1yhd1QBi
         bf8XKI7pGgKHa/WUbNlAuTyFU0LDrA4T6wKo+XofGlpgF2LpE2CWD2cQGEu63LhSpKiI
         5NiqesdKmnby+aoL/UoGf9ejnv/Vpn+jCgkk0TN7GIDbw0YxyO6ka8dq64MOb5JrjFsd
         g2Ry4XMnsfZOql7JIGXOE4UgQoSL+WnpG+VzgXeJcgQ3MYuuoWoj/xq39xW2BoSJWPzG
         oGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798854924; x=1799459724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0L3veOHld7govcjFl0DLR29tBXUyYrXQVNOlvPt+yao=;
        b=1hFOqZ+WSQXaccdLzN9DAWvPfhsz3Ez+vlOef323+2znmDjbaGoIkH0BMghgHZI6kd
         DdyCJtlZn9qbzz/lXSen1VKeOIvvMEHJAB+H51fk7xsxjQu3Oci83cpp40+dJ1Dm5Oag
         H6+a7toLqiycAANl7vtbi9/M2fTU00V5Fd96P56NSe9sbEAp+UFvJTOsYk5tZU1+Hac0
         JgZCCLJjRL2I6rjYWjEYvSKHhVhzE5DfxOfJch+xDHlqH73SCcBhiRkM6VexfswlD2ty
         LYk2CHc5Ll5I6ytZi4J/ZIVPUfvOtMueMaUnkMs27V/JHO27+/2tdBWOsmMasEy73bCK
         mPKw==
X-Forwarded-Encrypted: i=1; AL+hErHIMMAiBvun18UTjtmTB+csic7GnVMSmz+xBZX+lFZ6GOaFIfuR/CQf8Y11RN7sNXvxfXK4um2bWkYU0V9TYr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy7kMi5VabewZLUcs3+lq/iE0yxSmzyVkWS8BRXwm+nk82FJnq
	qkhY5KoKEIwgSs3MG8lCiMBsavMYBChG2M3zR9ONYT8oTQhELpNLDZ1r
X-Gm-Gg: AZFdTZcwvE1gB30UUIFlbOojuKY0JU7Elcw5PEu/C3tZZaowWB/l1qh/agO6R+WM4xs
	uAH+rN/L+L2qDN06tJLFIfRySx02OiM6CrRcf0MFmwud4Ibckd1SLlUtWfRtPZfSsTtk+1TRWQk
	uu8fvdssKqbjuRyjEm7aiWGfwS03EYyrZkTvivqxx+hX1p+3/wdWn6+yt9+1n2pVaA59/AVzgCJ
	xKktJr/7BUjra0oT3gb/ocILAWLT1uiBe/NCJxZoCC44QKnnOUxjECSVULTTTP1zSZgeGlJ2MNp
	I2Kz9qdn2aeA3IAfjPXTyni8CcAcaa+dxpDV9D1DrEmQTz8irzbDXOZT2rWLhB8HsfmqPpnNaeK
	DyIIeSQqERY9IKt6z8h0VA1Vcf5NfIGAV8QKYv8I4SL+x2DakPAylP2LBZtXc/42pLdvCK4FB9T
	5iEvtgw7L6JoC6Ueg1taQRs07doFTlkS62Grd/LdBTXqZWX+dWc/CuIw6NK0N1Qt0EWw6K7JKzc
	+wrXu/GjJ1yXlJ+VAYFycrm3E/KLobW0WToOtYr8COImZw7vCUwjyBx4Vh6+nytV7jFt5RwqPSL
	8kcpuJpGuimLNiZoQLpxMP91CHlDY4szu+5+s2m8AQKOFj2nxT2exh2ieWQ=
X-Received: by 2002:a17:903:244f:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f7722e8943mr267817925ad.9.1798854924281;
        Fri, 01 Jan 2027 17:55:24 -0800 (PST)
Received: from VM-0-12-ubuntu.. ([111.231.166.127])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm256215765ad.29.2027.01.01.17.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:55:23 -0800 (PST)
From: JT Wang <ewilde1311@gmail.com>
To: bpf@vger.kernel.org
Cc: skyman-wftw@hotmail.com,
	ast@kernel.org,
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf: Scale the budget that removes a raised bound
Date: Sat,  2 Jan 2027 09:55:00 +0800
Message-ID: <20270102015502.4111122-3-ewilde1311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102015502.4111122-1-ewilde1311@gmail.com>
References: <20270102015502.4111122-1-ewilde1311@gmail.com>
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

When a join raises a program requirement, e.g. the size of the context,
the verifier saves the successful pass and tries a finer partition. It
allows BPF_MIN_BUDGET for these retries, regardless of program size. If
that is too little for another pass, the verifier keeps the raised bound:

  (off, len) = (0, 64) or (56, 8)     requires 64 bytes
  the same after 20k other insns      requires 120 bytes

The program loads, but a test run with a context of 64 bytes fails with
-EINVAL. The same test run succeeds on v7.4.

Use bpf_precision_first_budget() when an imprecise state may have raised
a requirement. This is the larger of BPF_MIN_BUDGET and twice the
recorded pass cost. The limit on the total cost stays.

Keep the smaller budget for barriers and lost fastcall patterns. When I
increased it for all pessimized insns, some programs took 2.3 to 3.7
times as long to load without CAP_PERFMON, with no change in JITed size.

A test program with 900k insns and a raised bound loads in 2.03 s
instead of 1.77 s.

This patch and its commit message were prepared and tested with AI
assistance; I reviewed the code change, commit message, and test results.

Fixes: 09c84023b0b4 ("bpf: Verify in passes")
Signed-off-by: JT Wang <skyman-wftw@hotmail.com>
---
 include/linux/bpf_verifier.h |  1 +
 kernel/bpf/verifier.c        | 11 ++++++++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index b28bc97aa317..4a15d3568874 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1965,6 +1965,7 @@ struct bpf_verifier_env {
 	int err;			/* the first error */
 	u32 err_insn;
 	bool pessimized;		/* see bpf_partition_for_pessimized() */
+	bool raises_bound;		/* an imprecise state may have raised a requirement */
 	bool imprecise;			/* a state before the first error is imprecise */
 	bool over_limit;		/* see bpf_check_limits() */
 	bool too_deep;			/* see failing_path_trip() */
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 4bbc1219ad54..fe01d0ac47af 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -23297,8 +23297,10 @@ static int do_check_block(struct bpf_verifier_env *env, int prev_insn_idx)
 		new_requirements = get_prog_requirements(env);
 		/* a join adds values only to a range */
 		if ((ranges || stack_args || again) &&
-		    memcmp(&prog_requirements, &new_requirements, sizeof(new_requirements)))
+		    memcmp(&prog_requirements, &new_requirements, sizeof(new_requirements))) {
 			note_pessimized_insn(env, prev_insn_idx);
+			env->raises_bound |= env->imprecise;
+		}
 		/* a call or an exit gave the state to the flow, the error is from there */
 		if (err < 0 && !state->frame[0])
 			return err;
@@ -25440,7 +25442,7 @@ static int do_check_all(struct bpf_verifier_env *env)
 	struct bpf_snapshot *initial, *good_pass = NULL;
 	int ret, more, path_err = 0, err = 0;
 	bool guess = false, real;
-	u64 max_cost = 0, load_max_cost = env->max_cost;
+	u64 max_cost = 0, load_max_cost = env->max_cost, budget;
 
 	initial = save_snapshot(env, NULL);
 	if (!initial || bpf_precision_init(env)) {
@@ -25496,7 +25498,10 @@ static int do_check_all(struct bpf_verifier_env *env)
 				break;
 			max_cost = good_pass ? max_cost : env->max_cost;
 			if (!replayed && !env->for_log && bpf_partition_for_pessimized(env) > 0) {
-				env->max_cost = min(env->max_cost, env->cost + BPF_MIN_BUDGET);
+				/* A raised bound can keep a program from attaching or running. */
+				budget = env->raises_bound ? bpf_precision_first_budget(env) :
+							     BPF_MIN_BUDGET;
+				env->max_cost = min(env->max_cost, env->cost + budget);
 				good_pass = save_snapshot(env, good_pass);
 				if (good_pass) {
 					if (!offload)
-- 
2.53.0

