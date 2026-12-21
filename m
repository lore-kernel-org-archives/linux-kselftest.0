Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895024;
	b=OzRa1ZufFi+FezLli+QF7UfEmMVJG31RnXFduL0ibppIrvwTBSckfe4vEU+mIQXqVnRi
	 k4Wxpi26hU+/pBKptTmfxlA+szRkgDkFa7ub5QNbdk8/lIsXmZ/ZYnL8lIm4d2VbVID6i
	 EgU9PhkB4mx7yT8GuIoD6rXBGViE9Qzzw8zD6fMoWZOKmZ2j0hl590SrFEQzjM1dom2Ie
	 cn7UhSaBnRT0Dpw1hkzX2V8MgiB8mOM/fdCrKJ3TAgT8Fa5RBt5501spAz3ICcbFr0Ids
	 ilhBupm+0Ou1cZEQRWtV39XjiFUXBBrJkFdrvo7b7WmPf6vi0wIp/a4QSfjQjcByzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
	b=h4yo+7RgGmKikgISmUbUlviPeIim0R4+enGowgLx1Lm03Wepa6EVomjCDkUO7QfOC+6z
	 CClDuXCAB03nKxgx9/oqyTSYkqIENy4y8kx3u3CpZ2YW/EBaKvPYrFv9QNrxi4Ontimy0
	 zDYPLXroqwATLJvBzzc9OxPBkONSK8VoaDJyV2l3Ze6b2eZ7n6PBC8DeL4a2IPB7XZSA+
	 RrEHA3n1Pz660739A0G4JBKpRyty4q6+UamLlfqPx+qxhmccT8qJnvM2JQFbBWEs7fhbw
	 lT5NagBKZLwWWkP8f9Ydkna2zAXGJPXx0e/n86/1ffOC2qV/WoZMd6UbhzMSp/d7Uyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P6Q/wioY";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B0860A2601
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B0860A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6Q/wioY
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1525052a1so58783a12.2
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895024; x=1798499824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
        b=P6Q/wioYrTrbVqywCTDLbb1vBY8XFmDsQ2YtARDXqGl/qwvdFW3cVP52B0KZbcFhlc
         9kVzBIW14OWeehv12OQU2ThjaQ/BD1Akr6/aZNqXwajmgO06knZiSrKcSh0OdoRahAMK
         96JIxApM3Dmvr1jksn5HRD+qKRY3FY7UeTUMOrnrGt9kKpNSdSk3d7LI7A2FCji3dJey
         etOWTepHFv9kBfnnupqPYxmuK+me4i+4zDICM4XxB4aPEH5xsXFAfExaGp4/cXE7v9/g
         Qp8TeYsbyTcArBA4cy6z9ZGmJhSZjGKqgq4Csevg/k012WQjIzxYBoG8qra/AJgv5GSr
         VYQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895024; x=1798499824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gp3/bchiRf2TLgNv/hREl7gcwqUvh9Po+yGeXVjadSU=;
        b=FiOaCN650056BcvxGPvtZa/qEZQShk24fa3oZbtjHOp2VeikQy+hUalHo7WOS+Hpy7
         dY1y7SJ9qs9SvIxux1hhZQ0QyRVfmVB+B6zlhczmsN3rLeWAnG0hoMTBc+xDuQRDT0rv
         aHMYJqYRDv6ifzDL1t3YZeT54Btjv+iKqJldxOE4VQd2b6zxPW/Yg8Qj02HUOyRvGFto
         WU8JKFfth+tv1OabmDlTU785sS7b4LT//9+7l3/VM+/FCehtam8A3IyuCqV01+scTdl7
         yxv1g8NC19y5i0FEmxC4lTeEusH4QKKKD4ypb9orUfmwz2pkOEqnpYzWi5tOLdldu2m5
         6pDQ==
X-Forwarded-Encrypted: i=1; AL+hErEjOD0wyN58zAo2y0C28p9lwhDKiLP2FwITTqaFqXK+acUNBE6z+ABSrfPTo49ET/9u6eKcVkgCjszKIxvcgk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl8b6Fz7H8l1ejF4TgA34KelbuAqbzabCaOHUsJCocXVLCtowd
	hrroouMNqCBFWzlSIsYp5wePpsXIq6yLLXcJpaBSv5cBvvHr0QsU8QJL
X-Gm-Gg: AZFdTZdLSR/zOV6pc4WU7Nr1y6gkH68lnZRH3Nbl0lLqWDKxlLTWoTn+DGsi6LhW1i7
	mYFDP/Syw1CjIyzv1/dhBka81XRuJh7w8eP8TvaxH+LTv6rSxYujkwXJB4AMBkb9DSzOdoKQ5wL
	bVidunTYz9XPZkmzJW0y7i/T95ZjA3yu6GuQvWjodPh9b+FFyemUA9IDXd+BAmLm11Bcy04YXOE
	9u7ihd/09r4+I1rNzdTBx/aUvFOJR70I1ZXoGAvaEJ0OvkkV0d1QJZQhp9dXrL5jbGRGLzZYRDB
	u4rueEIN0PCo9uEvAvYFKld+/9T/Qt+/B1WSwhqmP2h3XMacedB+H4sOSdv433exRhIKhX+KBgj
	qGG78hp7rSYgNcSgVPNvsIjjUOQZn00jjsoSqWS5WzOxIJd/ZieIM25l2CPq34U0o+Dv/5/YrhF
	D7EH2V487WI7HVy7JjBClwYTCnHCmgQvRC5im5f7FcY3TZioVhduPL3/k+WBASuXEfPjeqFNSQE
	98D9JxjIFOCntVtwtlH1OW6v+9R8Wr8s5O1AXrZLCYcsDX9KMdqEc/CuLnWdFd+S5+pYmuasrsG
	q4DGIOiUcP+3U4/TzcM/GMh6a957mpaNq76wEXIe0359+GnduidXW4m2Nssa3emhBG0A2Gcfvkh
	Vfs6XHqyG0w43kXdZJTYGAUqQTP60v14V2Q2lBPRdHWJ7ZlGNee5uH9PNlw==
X-Received: by 2002:a05:6a21:9190:b0:423:693e:eea4 with SMTP id adf61e73a8af0-430df3eaf23mr147148637.43.1797895023872;
        Mon, 21 Dec 2026 15:17:03 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:03 -0800 (PST)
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
Subject: [PATCH bpf-next 6/6] selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
Date: Mon, 21 Dec 2026 15:16:43 -0800
Message-ID: <20261221231643.4148390-7-priya13swarn@gmail.com>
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

For each of the previous patches, a program that reads a 64-byte (or
8- or 2-byte) table at an index that is in bounds, and a near program
whose index can be one past the end and that must stay rejected:

- verifier_iterating_callbacks.c: the bpf_loop() index with nr_loops 64
  and 65, the key of an array map with 64 and 65 entries.
- verifier_ctx_rewritten.c: pkt_type (at most 7), vlan_present (0 or 1);
  mark has no range, pkt_type may be above 1.
- verifier_const.c: a .rodata table whose entries are all below 64, and
  one whose last entry is 64.
- verifier_var_off.c: four spilled scalars below 64, and one below 128.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_const.c      | 26 +++++++
 .../bpf/progs/verifier_ctx_rewritten.c        | 35 +++++++++
 .../bpf/progs/verifier_iterating_callbacks.c  | 72 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_var_off.c    | 32 +++++++++
 4 files changed, 165 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/testing/selftests/bpf/progs/verifier_const.c
index e118dbb768b..908707b5b8d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_const.c
+++ b/tools/testing/selftests/bpf/progs/verifier_const.c
@@ -95,4 +95,30 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
 	return 0;
 }
 
+const volatile __u8 entries_below_64[16] = {
+	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 12
+};
+
+const volatile __u8 entry_64[16] = {
+	3, 61, 4, 1, 59, 9, 2, 6, 53, 5, 8, 47, 7, 0, 33, 64
+};
+
+__u8 table_64[64];
+
+SEC("tc/ingress")
+__description("rodata: read at a variable offset gets the range of the entries")
+__success
+int rodata_var_off_range(struct __sk_buff *skb)
+{
+	return table_64[entries_below_64[skb->len & 15]];
+}
+
+SEC("tc/ingress")
+__description("rodata: read at a variable offset, one entry too large")
+__failure __msg("invalid access to map value")
+int rodata_var_off_large_entry(struct __sk_buff *skb)
+{
+	return table_64[entry_64[skb->len & 15]];
+}
+
 char LICENSE[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
index 5feba7e1af7..8284deb55ad 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
@@ -57,4 +57,39 @@ int skb_merge_loads(struct __sk_buff *skb)
 }
 #endif
 
+__u8 ctx_table_8[8];
+__u8 ctx_table_2[2];
+
+SEC("tc")
+__description("ctx: pkt_type is at most 7")
+__success
+int ctx_pkt_type_range(struct __sk_buff *skb)
+{
+	return ctx_table_8[skb->pkt_type];
+}
+
+SEC("tc")
+__description("ctx: vlan_present is 0 or 1")
+__success
+int ctx_vlan_present_range(struct __sk_buff *skb)
+{
+	return ctx_table_2[skb->vlan_present];
+}
+
+SEC("tc")
+__description("ctx: mark has no range")
+__failure __msg("unbounded memory access")
+int ctx_mark_no_range(struct __sk_buff *skb)
+{
+	return ctx_table_8[skb->mark];
+}
+
+SEC("tc")
+__description("ctx: pkt_type may be above 1")
+__failure __msg("invalid access to map value")
+int ctx_pkt_type_past_table(struct __sk_buff *skb)
+{
+	return ctx_table_2[skb->pkt_type];
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
index 45ed4487ca7..a5b8ec03200 100644
--- a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
+++ b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
@@ -956,4 +956,76 @@ int array_park_map_value(void *ctx)
 	return 0;
 }
 
+__u8 loop_table[64];
+
+static int loop_table_cb(__u64 idx, __u64 *sum)
+{
+	*sum += loop_table[idx];
+	return 0;
+}
+
+SEC("?raw_tp")
+__success
+int loop_index_below_nr_loops(void *unused)
+{
+	__u64 sum = 0;
+
+	/* bpf_loop() calls loop_table_cb() with idx 0 .. 63 */
+	bpf_loop(64, loop_table_cb, &sum, 0);
+	return sum;
+}
+
+SEC("?raw_tp")
+__failure __msg("invalid access to map value")
+int loop_index_past_table(void *unused)
+{
+	__u64 sum = 0;
+
+	/* idx 64 is past the end of loop_table */
+	bpf_loop(65, loop_table_cb, &sum, 0);
+	return sum;
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 64);
+	__type(key, __u32);
+	__type(value, __u64);
+} array_64 SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 65);
+	__type(key, __u32);
+	__type(value, __u64);
+} array_65 SEC(".maps");
+
+static int key_table_cb(struct bpf_map *map, __u32 *key, __u64 *val, __u64 *sum)
+{
+	*sum += loop_table[*key];
+	return 0;
+}
+
+SEC("?raw_tp")
+__success
+int array_key_below_max_entries(void *unused)
+{
+	__u64 sum = 0;
+
+	/* the key of an array map with 64 entries is below 64 */
+	bpf_for_each_map_elem(&array_64, key_table_cb, &sum, 0);
+	return sum;
+}
+
+SEC("?raw_tp")
+__failure __msg("invalid access to map value")
+int array_key_past_table(void *unused)
+{
+	__u64 sum = 0;
+
+	/* key 64 is past the end of loop_table */
+	bpf_for_each_map_elem(&array_65, key_table_cb, &sum, 0);
+	return sum;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_var_off.c b/tools/testing/selftests/bpf/progs/verifier_var_off.c
index bc45adafca3..f4eed5905a3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_var_off.c
+++ b/tools/testing/selftests/bpf/progs/verifier_var_off.c
@@ -805,4 +805,36 @@ __naked void stack_ptr_var_off_in_loop(void)
 "	::: __clobber_all);
 }
 
+__u8 var_off_table[64];
+
+SEC("socket")
+__description("stack read at a variable offset gets the union of the spilled scalars")
+__success
+int stack_var_off_spilled_union(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 63;
+	v[3] = (x >> 18) & 63;
+	return var_off_table[v[bpf_get_prandom_u32() & 3]];
+}
+
+SEC("socket")
+__description("stack read at a variable offset, one spilled scalar too large")
+__failure __msg("invalid access to map value")
+int stack_var_off_spilled_large(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 127;
+	v[3] = (x >> 18) & 63;
+	return var_off_table[v[bpf_get_prandom_u32() & 3]];
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

