Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895020;
	b=TPPLKI43xpwDHSFCtFWn8qF1+mrEMrPm7zlZsTm137ZT3hgSz9UD5l1jJP9Zo3ySoNiJ
	 X0nxIEWheog+FvUdDk+QGOuZN7esfS49+cs6CCBBMsXZwI/dGxVMXqCuhBdv14pm7Easd
	 FQKdPXTnouPFAavBsbA3JWug53CondhW4+XJBJ3YjUohTDI6G84kOaemsnoZc62oYvtsh
	 ReN3AZ5V25KGoK3nzxr3u00Vv4g38UGSSF/HMHSqAAJrVmAdB84X9rOR2neCCyURwP3zu
	 ao10EC00f++bMO5e7EiYQ+nNSh5TrfCLSliICg3MF+fFptLmqYAJ0SVHyv30AXfUkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
	b=WZmRIuVPHNQ57Ix5rqpqYoxUd3Qtr8KFhXWLBBENZVEsI3n+PRDGmpvEoPr3CjD93cAc
	 5f+4CgTsZVWYN91djzrcd/yU3ZMFyhXsRKwcOVBQY3EAUWlVLnxzJiyZoQeAELCxybwv2
	 eX9XuagimsM2ua2bA7K28R64ZzwqvLkAeawZi4MgRhMBa2Xu2X6GvPJaZI5JTAhgzh5vw
	 yAN5cdRXW4ufxC4MK2FNYnaDcO+7P91RCJE9WuZUkFBGt/HrsOQDLrg9e2G69pfqmhhQJ
	 0K7h/GWRoZvoyO+lTiQ1E2wTyadvVZFZWJ6N7ijbnjFEC8YU5bbEDhp7aBo5fOUb01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7C1606A68E
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C7C1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGgjvKpW
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so78112a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895019; x=1798499819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=fGgjvKpWtDYRS71PbR3hEEt3tq/kZNMbvmXPr1zokUnV+cy7otGt3fURTvxu9DJmb5
         joo9NlI4JYe9earKslEIYHPONIiZCkB/SUq3/7lvASFoLLnSDYUMXp2qxSgj1A/uZZxl
         JyJnOdo5C72XmTGaY2thFv5xUirSV5p1duuZcrfGWeQU/wKvjhvDTrq74u71nBo5tCBf
         0stFeNrIX5dHfZGXCS1fmL9897jRgbsOwne6T6pVYeHPSMo23JVBrbBMcKjXiZ9p0Zel
         hxbA1AOQdNfJMibZm0OYTooxiIUoWgCmbZ9r5LorK1b4me/VIeJCrulwXnAcy2Tpx9gJ
         axVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895019; x=1798499819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7coRR+UZRDVh8l+QQIVQbmHKhCyrrrj3du4kMBG/mw=;
        b=h2I2M8vgTKC0iv0bFP+rTY/eWN3g1IF0WQKtqlKcNFIiCT6zhbl3cg/RXYKXEG2rDI
         8q06P1upuWO7k+3rvZ5pDmER+h/6C2Yq363F/RvMsDKtGKYo6jeWYkq6Hm77+dIC2BJv
         zxTY0oB/vnZjFwJaYZgBJ97aE0dYsOH7W2ovtGBpMyz4Ben6vWKzWMPkCJ7xw6E8OzfZ
         rlChatm7vwSqtkGtcrcBUjtoJCzENpjio9nApqeuxCK2wi1BI1N0enLvubnIUBgH4anU
         L//xDl7WJnNR8Tc8t9wxMrKe3vGEsAlGrsj34PAipzr2P8VlPAHpi8mNPYhPWLwb7pZ7
         ph3Q==
X-Forwarded-Encrypted: i=1; AL+hErHHXZ0z5VWWhAMG8llk/gTHntlphd443IAkiCzFnFDDZINTXExRLC0bG2eSYV0I/+8Fkb3U3WmSm72wXzM+Wso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoqN5eW6sT5DA2Ih/tITU/1a6udhy44PsUDlBoCRytTT1dydLb
	vrx+w9IJPJu7I7OfMpj+czVPBRFJZebaQvkmGFFAAbkfnIftsoJ3yzGQ
X-Gm-Gg: AZFdTZc8MieWbhtJfGQlm33CSy12nM5zd/Pj6Eb+xJu0w0lMe+1bssRU05hzWzY8ABB
	3V1ll/4jPCs+PmbgHge4wM4TuFDoOF83/WOKWBkS0+By4/28tivwJYebd4dmgjDgeelXaSgmRC0
	YT7uknRjoEi0O6Z5hfuhCN+Rn/jaWI8x0xT0CAfDeynJRr2nlOm+QISlj9rpaWPDcgE4C2X3uib
	zFJSEoKbWbLnwcB7IUychsYIJImwiUwqjxT2D6SUffuOzJg/OtU539ldkHmL2AY8pZg26AnVpHH
	4Du78zX3+bvMtgKHVoAzFvzqtQdc7QEOHBm24EM8iZzPOp6PiHzmkVilGySNjX06avUSIXjTMbj
	K6DznoUkZgu/QW0NODrLWbD/fE56+PhUdGmhxK0DH15pVf/v7THLT7MMd5EOjhWNg9kjnVv4Yqq
	D9zdFmOxY6DIy8srr9UCwRyiEMzk9/eAWpVi5VHmkDaw836BcfGbaezKDmOEVsobvBuYvarL6t7
	O7jFv3HtX1wV9CkyXYi6hab7euHh50eDNvFory+rhOxl5CusQsycngdOoxx8LeWaypaJHUHGCsD
	RFLe/o1gTN1J2BYT+Ubpt08T4kM7K+Ageh7CsWwIW0JHmpSLSsCdUPISbsLdd0MOsTH3y07Ttw5
	k7cP4hFAD74P/vmDYDMqLFvVbZnGxGIzL6Q8tB7pH69L+oXwQp/bGIAGbXA==
X-Received: by 2002:a05:6372:4592:b0:42f:a5cf:d08 with SMTP id adf61e73a8af0-430daddc5f7mr196946637.2.1797895019456;
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:59 -0800 (PST)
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
Subject: [PATCH bpf-next 2/6] bpf: Bound the key of an array map read in a callback
Date: Mon, 21 Dec 2026 15:16:39 -0800
Message-ID: <20261221231643.4148390-3-priya13swarn@gmail.com>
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

The callback of bpf_for_each_map_elem() and of a timer gets a pointer to
the key. For an array map the key is an index below max_entries, but a
read of it gives an unknown value:

  struct { __uint(type, BPF_MAP_TYPE_ARRAY);
           __uint(max_entries, 64); ... } cells SEC(".maps");
  u8 table[64];
  static int cb(struct bpf_map *map, u32 *key, u64 *val, u64 *sum)
  {
          *sum += table[*key];              w2 = *(u32 *)(r2 + 0)
          return 0;                         r1 += r2
  }                                         w1 = *(u8 *)(r1 + 0)

The read of table[*key] is rejected: *key is unbounded.

A 4-byte read of the whole key of an array or per-CPU array map gets the
range [0, max_entries - 1].

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 9dac2c117d0..d78bd74afd2 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7804,6 +7804,19 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 	return 0;
 }
 
+/* The key of an array map is an index below max_entries. Callbacks of
+ * bpf_for_each_map_elem() and of timers get a pointer to it.
+ */
+static void mark_array_key_range(struct bpf_map *map, struct bpf_reg_state *reg)
+{
+	if (map->map_type != BPF_MAP_TYPE_ARRAY &&
+	    map->map_type != BPF_MAP_TYPE_PERCPU_ARRAY)
+		return;
+	reg_set_urange64(reg, 0, map->max_entries - 1);
+	reg_set_urange32(reg, 0, map->max_entries - 1);
+	reg_bounds_sync(reg);
+}
+
 /* check whether memory at (regno + off) is accessible for t = (read | write)
  * if t==write, value_regno is a register which value is stored into memory
  * if t==read, value_regno is a register which will receive the value from memory
@@ -7839,8 +7852,12 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 					      reg->map_ptr->key_size, false);
 		if (err)
 			return err;
-		if (value_regno >= 0)
+		if (value_regno >= 0) {
 			mark_reg_unknown(env, regs, value_regno);
+			if (size == sizeof(u32) && tnum_is_const(reg->var_off) &&
+			    off + reg->var_off.value == 0)
+				mark_array_key_range(reg->map_ptr, &regs[value_regno]);
+		}
 	} else if (reg->type == PTR_TO_MAP_VALUE) {
 		struct btf_field *kptr_field = NULL;
 
-- 
2.53.0

