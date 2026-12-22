Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904508;
	b=1Babg7Dgcx3k6XyD6uk+Ix/MmOp+kckp/P/Nr94a6dr5NP6iSQvZadq5NOgOsMIouIwO
	 1BSjExsyfJNhXwt6R72Htw18nmHBujzjXmr6GC2dLf3MGspOXg5cpbFMUtKiQ5ctrFXu3
	 Yd3FGFc+ovUbPI9zAmIGEaxN5G5dRsDf0pTQJrfM/wIlMFqZmPwvKai+kzxDSR6hPOqfs
	 14e+bPjq8SjUmd6oAPXwatNmJSAT5hj8a+oKOmUyY9Tr368HFDyguUWGmY68lqiyp7T1k
	 ky6qJ3HVhR4evjEpdwe5LJ3CpQ1+N8Q/X/YtzX0CBjf6VoEMRVhs69o8Ud0LSlxeOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
	b=o8GL7lceW8jmCpXTMtr5R61EubLNBccSR9taLFhVQ1NqXLVV4sh7SyarKsC3mwS8XzKP
	 e9DrP+LDUbYhgz+OqhXYZTeACHAmFYEP6Dy3M+xZstlH4f2kAH+9PejSHUnDsSFWx+R6X
	 Z80T9sGFqn55WMEjb9d2Lf5bfKFyqAl06A2NUQRciP4bsdazOor0CzELKB1j7z3348gFV
	 Dw1qaiNw0rLEEQjqMaIiWQ0OYLCeEnJwRUg59WveHQSPS6JPxQ7/rY6sXPWF7ji+bpKEk
	 bRIy1FBUNU8pA3c/92amejWBvFk2YRJrEPaXgAwiSgE+r2W43CJPL9nQFZHWjbGw5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DglX/yOG";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC0A606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC0A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DglX/yOG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso114034a91.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904507; x=1798509307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=DglX/yOGdMUr6EGa8TYzX0wEhAXA5yA0pojwnm3ZQWBcBEcCgI+Z1Diti8QkwuBe7H
         7a94CWpMk1M8G3wgwGnG5Ow2CUWb6ca34jPsaXbmO+QIgOdWxKRg/Bnrsrdlxdr+GZJD
         M6e2U3MuaO4jLlfWWe+Sac2ZEqMOGCNYz1SJFvw7sl+xWSzoQWakjpLA7A5GB+6507SX
         x9Dw4Q9R5t8pUURrsjgPWHCewjD/ilaA3rTE/RilLy4bixbdmJHe4zZlh6RlQRon1XND
         AbxFeFR758TM9PjaJPWqi99HDsBjn/zrGVM+D8hbIGr5+7Haoi4bJwEuOw7SKOHPukJV
         Gd2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904507; x=1798509307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sEXVssicKlZyD4+tom0DZlwrFnplzdTYV4aT8Fesajk=;
        b=Ksn13hcO4FZRRJo4TzIVLhFRu6w+04aMv4aT/+J8YmJhVxZQZB1u+llyxz/GBXvT4i
         l2KxTP3UsVgkOmyYH67fmxHu+HFrdAQ/o7kAh+3jp6+ytWr+lyOH+geDE9flNdGGRwg+
         L4oxuCFKzHh86C2rqAhLiZsDu5xNmDIIjJKLIgSVHYFsxnMR1r/cWgm75EJDQD++hKf8
         IuL/JhGgcyDuuC+b9PBkyE90Re5XYVZlN2WX3KZDD8Kwvt/fvJyKfikQQ3p1ZnXEL9q6
         Y72LCgSzDsjn+abIU5mJdbka+Tj8He/2HrruZD+l3ibPLBsHVp1uaiWRkNuF0XZCuR7q
         UAUg==
X-Forwarded-Encrypted: i=1; AL+hErHrI3yBRHI9Tg1hh2l3q6eCw33rg4J+8tZqWynHuaJ6TytxazBI/c+/nGVotn+0wfZSIrmzxg4YMk/3u2to/MU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj4bf9ib4uCoKaBQFhd7TKDysF3KvApmDjWssuuUtXhLOeUsGm
	2pg4qtEN+hDmaCLm5mA+7kZNE8AC6OJFCS6i7N0iwAYHuHoocu6A5t56
X-Gm-Gg: AZFdTZdqlXQY3lsCbLiankvyXbfsqSOiMdB395arReY+flZJJ3PYiOwo7c1ssnjjlwR
	jLYDfm8tFa5Ncu+ZqJaiCbvfTeZUCX444DuOe9Cm1GCew06a5wwk09TSK2ysFwXIk4phLbYQs4D
	bSW8ZkYRj5Nn/Npwbcw4Y/hSpyir0ugmPv3Hjr7+vcV8a24SRtuMP0M5CQiQJT3Fr5gp6dJvNmf
	ylXaQZ+58FiXGcnEhMupsb76S0hH6qfwvnwCZ3eomp8BtR01tX4dHsPafkiHmKodpIS9Hh+PIxL
	m3yViD819jEk8Gu0CugDN5IbF5pzDhAxOgX0BcrL9uAVH26idOTceeiYVqpm4yRzz+xTIjeC5wq
	l8uMzLnJLfwnNrxCIDCSeZspVbp381bs38ip4KZeLyXnl9lSwD0yhkZoLsMnJe6o4OFz+U5q2q+
	9DuItGiWTcpvDchA4n3eVqlbCHBKstO3nGylH5unOwg2sLSfn+dC2BnvTvkxCQe5jpS1tVAUCw/
	5ycZjVqxiM/Ue8gHedjxnbyOw10ZJ7b6Cf898BvTlyhjeUcPl1vL+WDuKXwXW/xFRU2Q5FHnejP
	h5EwEO6UUw9z/ibu4Wxwi9x2tanbp5ZADnMAhPtgRui+ulTNVs/DOSvTlsX/Ea2lzN5oGiqFtPy
	n/6NqXmJNhDNzPI+BnNIfI30twbpjikUoU15dx8FOBDu6f+Y5aYPUuGi2pzxR2stQfu5xM5UhMM
	PAlwxI
X-Received: by 2002:a17:90b:3c12:b0:3b9:b910:aee4 with SMTP id 98e67ed59e1d1-3bbbaeb583bmr457750a91.7.1797904506651;
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:06 -0800 (PST)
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
Subject: [PATCH bpf-next v2 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 17:54:13 -0800
Message-ID: <20261222015417.4167978-3-priya13swarn@gmail.com>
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

The callbacks of bpf_for_each_map_elem(), timers, task_work and RCU get
a pointer to the key. For an array map the key is an index below
max_entries, but a read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read, not sign-extending, of the whole key of an array or
per-CPU array map gets the range [0, max_entries - 1], with these
exceptions:

- A map with BPF_F_INNER_MAP is left out: the array used at run time may
  have more entries, as in can_elide_value_nullness().
- Without bypass_spec_v1 the key gets no range: a mispredicted exit of
  the bpf_for_each_map_elem() loop may pass max_entries.

The load may write the register that points to the key, as in the
example, so the map and the offset are looked at before the result is
written.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 5a6960be605..7cf976a0685 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,29 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/*
+ * The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem(), timers, task_work and RCU get a pointer to it.
+ * An inner map with BPF_F_INNER_MAP may be replaced by one with more
+ * entries. A mispredicted exit of the bpf_for_each_map_elem() loop may
+ * pass max_entries: bound the key only when Spectre v1 need not be
+ * mitigated.
+ */
+static void mark_array_key_range(struct bpf_verifier_env *env, struct bpf_map *map,
+				 struct bpf_reg_state *reg)
+{
+	if (!env->bypass_spec_v1)
+		return;
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	if (map->map_flags & BPF_F_INNER_MAP)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7862,17 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
+			/* reg may be regs[value_regno]: look at it first */
+			struct bpf_map *map = reg->map_ptr;
+			bool whole_key = size == sizeof(u32) && !is_ldsx &&
+					 tnum_is_const(reg->var_off) &&
+					 off + reg->var_off.value == 0;
+
 			mark_reg_unknown(env, regs, value_regno);
+			if (whole_key)
+				mark_array_key_range(env, map, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

