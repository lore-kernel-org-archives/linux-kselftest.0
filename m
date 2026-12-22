Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904513;
	b=ugt9GwG/3J3q21KkVK+xfAkDaAeTEUfqq3KVMoUn63/2BgZ+uTKBAyXgBKAnaGnXlM84
	 KDWuRqLXpl7F4ULODAkgucYxqmcRyBVCctN7t8wR5FI6BoLwZUJESeuFChCbLasSFec2Q
	 7hA84fVpFvK/TUocThToTiQd5Gezhuo3C+5AN47TkHkiDsuazTm8RLBaDuw+IzLU5gYKq
	 qRUDmq+l9zw1neQysZDVsGfa91YbP7vwb2SqxckhmQRje2572gUImT1NlxL5CEItljS+H
	 rihtvHm7GxfWIviExIfxv9Dc0iNbyvETlehYC0p6DyHYTMZ+8uVVP8IR4ICGHOBOElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L9aIpqJX/Wlcse2hCL5Q4MXOz9SiuiPHDOWVn1GsmkM=;
	b=Iq1/vCLaXvdZCCg/469nykvD0ZOqCht/44+3ADqNo9ncTO6LeFStdRanBxQ9nMek8LE8
	 pvu8UzYxnjDn4X34UMdQxM2MMBllwIdsp+CxOHAhCEriMgwvSiRmlMzbE0pd+7HJ58vUn
	 rDxdiDQpYGYzNSY69hpk5/SeoMKobO9cX0D1E53CuBBUrfTJrG0tZ/nULUWEUCvaPiA07
	 ozP7WAOdEcXPcDW5swzc5XUDmFpM6hq7L0n//zMEU5/FfQtu8LMRILR+gok4NeMkLZLzy
	 ulxSuNOp7UyvcuiuKi5JSKP3RG5f/HDg0gAhcQD6/yR3s3FB+3FctdP5QtP5Xo5PMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/QlHCkN";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D30E606A6B8
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D30E606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/QlHCkN
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so1892265ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904512; x=1798509312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9aIpqJX/Wlcse2hCL5Q4MXOz9SiuiPHDOWVn1GsmkM=;
        b=m/QlHCkN1dq5Vrz7sQTMD2Oim+avdxVMivSv+qtJUmoX869cHm1t6rcf2RPDLiS9/X
         AJnvutBdcXBDYOC5gudptLNcz+C5Lx6k8tPjETrZ9w9B9gs05Of3dsUlkjmVNHaAed/R
         Jv20ae78/AMA1MRmImFftDNZFXoZrL2Briqwo9ztq8qdlcbhqfpiQNki5rhVpKzLb7wE
         SYedBdkATTJfbahdctzrNCtWVpyYlrlzJ6TmQAFIFKBEMcqwvDzJVB9qCZVMzHid9ciD
         WnolWLl9R/USnD6iv31UIdHn6D1rCUQ/D4A14LpznlY43ajfLy6BE9SwSEHBKpCLDiaO
         3JFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904512; x=1798509312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9aIpqJX/Wlcse2hCL5Q4MXOz9SiuiPHDOWVn1GsmkM=;
        b=PeCoc96rDhvyxYIAoIaxnag3c7Np7MWFewdFLY0VWqtRr8GPmOyimXGAQQPBGfac58
         J+6ziWZ4T0LfNc0PG9oMlR0PJnhWihCo9B85w0xvbnp1cdkwsoJHTt23lAYhayD/Kmwk
         0UHmFOub+gE6F1tcm66HswY9blrBNpl8TuWLr3CpHl5UH+Lqf0eyaB5XH+3hAG0p1wL3
         DwBLby0lx3ietAgYgqsmYY7XWrZz4SQO07MOzI9N+hmE/aSF6gMTbTOZRlyTzYJqHZGJ
         UDEoAyD13XQUWEg9fXT68jxMv6Hera3BJTOAcMiSNzvmXiM1Pf256p3frlpOe1QyCQUA
         YPlQ==
X-Forwarded-Encrypted: i=1; AL+hErHSZh/d3E01qumYcWVQEa9LSTrHI7i0mC1UHEhmbgg8Y0Aa2ASRf6W6KV8UqWqWljBkb/3j5mLH9QRoFG78HZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvvNJdS4I0aVuZeipzJlaZOlCbfZVBGkNAu/kCcBlFTj6cvo53
	PyQCiwkynUzoR4TwUt6YBwuwSvRKh9vJj2/ZTh3jNfq/GwKKMcWZqmjB
X-Gm-Gg: AZFdTZf+zvm2QeSGFOAwTAwMObNyJgVxihZDwi0o7LEgutgnEKrGEsY/UgIymKDvFjf
	qqB0ub5jSn4n7hvgUtVQIsVbhj0kOftmZkIP0JUgguCC7ESgVB7dMSmPfBQ8DE9hNGzkHiKhFJ/
	acQJcO9+nvyY3lGV/LxJmIrwlFS7Jcctm95M5kdo3h0d4Toj9b1FvPoVEcz9WZutC96CYvtTyxy
	ABo7X21gEsan01o4uKDY/WnsL8KFCDVe8HDN0yNIfn82RT44SYJUNQROi81SnnuGSzh5dhJ+OEp
	i84tg13h+47s3pTnJsghPitm7lfxF/R/WkA8tXy48lD01PC5bjhgdJlq8dC0iFskiR5j+2/l27w
	buCiSdOYtg2svMf9/OuErGeSUhVE4tccNI7RXvdeoU2B75BwPeKdHqVIjAA/VTvzB+EAGbUSXML
	MEDl8prCC7mhTgTj7LvZmrZ/sIfBC53xyj7wEVCC1EzKf3IfJWC7k4MQVwJoiUNhGeII9HbrqXB
	jCgvwJ6Q+fn9Pn0LpKJYCn6sX4vZLa2QOW0P1KlHacQQw+N5KACRVcGBzNpreoch6JeRB+IUXQj
	TZIA49/jPsq7LFFxJdti+1rjEzZ+JWs/NdNvZQkbh9EnjmKOAfwRi2HQfGJLMEgm1Ag4I52lRwy
	g95HdypsP87SOGfq7GfJ1PBjY4+nhYLckqs5McweTofeMU/UscLoM4eCkxn3htZBKR+yPKaIcJu
	PjvTM=
X-Received: by 2002:a17:902:e811:b0:2f5:33bf:1f0e with SMTP id d9443c01a7336-2f77213c462mr2627495ad.13.1797904511584;
        Mon, 21 Dec 2026 17:55:11 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:11 -0800 (PST)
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
Subject: [PATCH bpf-next v2 6/6] selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
Date: Mon, 21 Dec 2026 17:54:17 -0800
Message-ID: <20261222015417.4167978-7-priya13swarn@gmail.com>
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

For each of the previous patches, a program that reads a table at an
index that is in bounds, and a near program whose index can be one past
the end and that must stay rejected. Each table that is indexed is in
its own .data.* section, so that the map is exactly the table and the
rejected programs do not depend on the order of the variables.

One accepted program of each of patches 1-4 is a socket program that
also runs with CAP_BPF and without CAP_PERFMON, where it must be
rejected for the same reason as without the series (Spectre v1). The
stack one needs bypass_spec_v1 for its variable offset anyway.

- verifier_iterating_callbacks.c: the bpf_loop() index with nr_loops 64
  and 65; the key of an array map with 64 and 65 entries, of a per-CPU
  array, and of an inner array map without BPF_F_INNER_MAP; the key
  loaded into the register that points to it; the key of an inner array
  map with BPF_F_INNER_MAP, which must stay rejected.
- verifier_ctx_rewritten.c: pkt_type (at most 7), vlan_present (0 or 1);
  mark has no range, pkt_type may be above 1.
- verifier_const.c: a .rodata table whose entries are all below 64, and
  one whose last entry is 64.
- verifier_var_off.c: four spilled scalars below 64, and one below 128.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_const.c      |  28 +++
 .../bpf/progs/verifier_ctx_rewritten.c        |  37 ++++
 .../bpf/progs/verifier_iterating_callbacks.c  | 180 ++++++++++++++++++
 .../selftests/bpf/progs/verifier_var_off.c    |  36 ++++
 4 files changed, 281 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/testing/selftests/bpf/progs/verifier_const.c
index e118dbb768b..6a54a2ef573 100644
--- a/tools/testing/selftests/bpf/progs/verifier_const.c
+++ b/tools/testing/selftests/bpf/progs/verifier_const.c
@@ -95,4 +95,32 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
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
+__u8 table_64[64] SEC(".data.table_64");
+
+SEC("socket")
+__description("rodata: read at a variable offset gets the range of the entries")
+__success
+__caps_unpriv(CAP_BPF) __failure_unpriv
+__msg_unpriv("invalid access to map value, value_size=64 off=255 size=1")
+int rodata_var_off_range(struct __sk_buff *skb)
+{
+	return table_64[entries_below_64[skb->len & 15]];
+}
+
+SEC("tc/ingress")
+__description("rodata: read at a variable offset, one entry too large")
+__failure __msg("invalid access to map value, value_size=64 off=64 size=1")
+int rodata_var_off_large_entry(struct __sk_buff *skb)
+{
+	return table_64[entry_64[skb->len & 15]];
+}
+
 char LICENSE[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
index 5feba7e1af7..55f72d73f0c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ctx_rewritten.c
@@ -57,4 +57,41 @@ int skb_merge_loads(struct __sk_buff *skb)
 }
 #endif
 
+__u8 ctx_table_8[8] SEC(".data.ctx_table_8");
+__u8 ctx_table_2[2] SEC(".data.ctx_table_2");
+
+SEC("socket")
+__description("ctx: pkt_type is at most 7")
+__success
+__caps_unpriv(CAP_BPF) __failure_unpriv __msg_unpriv("unbounded memory access")
+int ctx_pkt_type_range(struct __sk_buff *skb)
+{
+	return ctx_table_8[skb->pkt_type];
+}
+
+SEC("socket")
+__description("ctx: vlan_present is 0 or 1")
+__success
+__caps_unpriv(CAP_BPF) __failure_unpriv __msg_unpriv("unbounded memory access")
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
+__failure __msg("invalid access to map value, value_size=2 off=7 size=1")
+int ctx_pkt_type_past_table(struct __sk_buff *skb)
+{
+	return ctx_table_2[skb->pkt_type];
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
index 45ed4487ca7..973842a787c 100644
--- a/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
+++ b/tools/testing/selftests/bpf/progs/verifier_iterating_callbacks.c
@@ -956,4 +956,184 @@ int array_park_map_value(void *ctx)
 	return 0;
 }
 
+__u8 loop_table[64] SEC(".data.loop_table");
+
+static int loop_table_cb(__u64 idx, __u64 *sum)
+{
+	*sum += loop_table[idx];
+	return 0;
+}
+
+SEC("socket")
+__success
+__caps_unpriv(CAP_BPF) __failure_unpriv
+__msg_unpriv("math between map_value pointer and register with unbounded min value")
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
+__failure __msg("invalid access to map value, value_size=64 off=64 size=1")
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
+SEC("socket")
+__success
+__caps_unpriv(CAP_BPF) __failure_unpriv __msg_unpriv("unbounded memory access")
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
+__failure __msg("invalid access to map value, value_size=64 off=64 size=1")
+int array_key_past_table(void *unused)
+{
+	__u64 sum = 0;
+
+	/* key 64 is past the end of loop_table */
+	bpf_for_each_map_elem(&array_65, key_table_cb, &sum, 0);
+	return sum;
+}
+
+/* The key is loaded into the register that points to it */
+static __naked __noinline __used void key_same_reg_cb(void)
+{
+	asm volatile (
+	"w2 = *(u32 *)(r2 + 0);"
+	"r1 = %[loop_table] ll;"
+	"r1 += r2;"
+	"r0 = *(u8 *)(r1 + 0);"
+	"r0 = 0;"
+	"exit;"
+	:: __imm_addr(loop_table)
+	: __clobber_all
+	);
+}
+
+SEC("?raw_tp")
+__success
+int array_key_same_reg(void *unused)
+{
+	bpf_for_each_map_elem(&array_64, key_same_reg_cb, NULL, 0);
+	return 0;
+}
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PERCPU_ARRAY);
+	__uint(max_entries, 64);
+	__type(key, __u32);
+	__type(value, __u64);
+} percpu_array_64 SEC(".maps");
+
+SEC("?raw_tp")
+__success
+int percpu_array_key_below_max_entries(void *unused)
+{
+	__u64 sum = 0;
+
+	bpf_for_each_map_elem(&percpu_array_64, key_table_cb, &sum, 0);
+	return sum;
+}
+
+struct fixed_inner_array_64 {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(max_entries, 64);
+	__type(key, __u32);
+	__type(value, __u64);
+} fixed_inner_array SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__array(values, struct fixed_inner_array_64);
+} fixed_outer_array SEC(".maps") = {
+	.values = { [0] = &fixed_inner_array },
+};
+
+SEC("?raw_tp")
+__success
+int fixed_inner_array_key(void *unused)
+{
+	__u32 zero = 0;
+	__u64 sum = 0;
+	void *inner;
+
+	/* without BPF_F_INNER_MAP every inner array has 64 entries */
+	inner = bpf_map_lookup_elem(&fixed_outer_array, &zero);
+	if (!inner)
+		return 0;
+	bpf_for_each_map_elem(inner, key_table_cb, &sum, 0);
+	return sum;
+}
+
+struct inner_array_64 {
+	__uint(type, BPF_MAP_TYPE_ARRAY);
+	__uint(map_flags, BPF_F_INNER_MAP);
+	__uint(max_entries, 64);
+	__type(key, __u32);
+	__type(value, __u64);
+} inner_array SEC(".maps");
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARRAY_OF_MAPS);
+	__uint(max_entries, 1);
+	__type(key, __u32);
+	__array(values, struct inner_array_64);
+} outer_array SEC(".maps") = {
+	.values = { [0] = &inner_array },
+};
+
+SEC("?raw_tp")
+__failure __msg("unbounded memory access")
+int inner_array_key_unbounded(void *unused)
+{
+	__u32 zero = 0;
+	__u64 sum = 0;
+	void *inner;
+
+	/* BPF_F_INNER_MAP: the array at run time may have more entries */
+	inner = bpf_map_lookup_elem(&outer_array, &zero);
+	if (!inner)
+		return 0;
+	bpf_for_each_map_elem(inner, key_table_cb, &sum, 0);
+	return sum;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_var_off.c b/tools/testing/selftests/bpf/progs/verifier_var_off.c
index bc45adafca3..c9032a0787d 100644
--- a/tools/testing/selftests/bpf/progs/verifier_var_off.c
+++ b/tools/testing/selftests/bpf/progs/verifier_var_off.c
@@ -19,6 +19,42 @@ struct {
 	__type(value, long long);
 } map_array_8b SEC(".maps");
 
+__u8 var_off_table[64] SEC(".data.var_off_table");
+
+SEC("socket")
+__description("stack read at a variable offset gets the union of the spilled scalars")
+__success
+int stack_var_off_spilled_union(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+	__u32 i;
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 63;
+	v[3] = (x >> 18) & 63;
+	i = bpf_get_prandom_u32() & 3;
+	return var_off_table[v[i]];
+}
+
+SEC("socket")
+__description("stack read at a variable offset, one spilled scalar too large")
+__failure __msg("invalid access to map value, value_size=64 off=127 size=1")
+int stack_var_off_spilled_large(void *ctx)
+{
+	volatile __u64 v[4];
+	__u64 x = bpf_get_prandom_u32();
+	__u32 i;
+
+	v[0] = x & 63;
+	v[1] = (x >> 6) & 63;
+	v[2] = (x >> 12) & 127;
+	v[3] = (x >> 18) & 63;
+	i = bpf_get_prandom_u32() & 3;
+	return var_off_table[v[i]];
+}
+
 SEC("lwt_in")
 __description("variable-offset ctx access")
 __failure __msg("variable ctx access var_off=(0x0; 0x4)")
-- 
2.53.0

