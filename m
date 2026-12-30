Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603525;
	b=4VjZZHuIEBkEOZRO6IOxe0N7nyKmo8Tkve5RPKZlw7eCksxMpVxfNK6xfWWn+aojpHjf
	 8KPJGPSeGuSTKPFb61nlicxOBWasiBKHKbMloyIuJj2hElkq4uw5pi497jQhRuKyTfVJz
	 syMWPd1PbsETj0xoCrw+mwx1aMrWDB1hCATkRvQ1Wq2v7nBpH43ged+0HEboLa8V6Mn+l
	 G5z6aTj8/ljUiblxJ2/SuoAzJolteqySifC7lm+B22vAaonH/HsSH0nJJKXNhc0nfoKKK
	 Cf489BHYMQUa4qlR4+UEU5RC+FdGbz1aTEa+0GnnMhWkaTqdeT3WICFQmupJ5CIDYrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rsza3egzVS74scovHd2yJ2srLhMufo7W+q24bCwn9oE=;
	b=X76/lAqH26sXZ6lG+FtnNUy2Lq85E7M2aMZgVDQ787fotEkSOfuGp4fgPqst5Q+lk/lK
	 fKLtebeNgURsFNYn4bFItTmlXJdr4r2TzCh7Fu68m0WgcrmbIp66QMu1odLcaV/ugVbr9
	 Pa7t0mpeGf+1cVjD3wULkkQOkV7fzzWGI8toz1g7dvaay8DqhE6U68D3rnZdvuNJ/L5k3
	 whRycasBCc3vI4YYoqQcUZ/JpoqCRXUIjh+e50SI76sGN6nuQ83aAwa0fPW6PDqgGDIOB
	 TpshcTj5ZyO5pWydAlwOMR+ifCnGE/Game42vNlSelegwEey0tlCJDdCKKDjknHuovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFeuAgJw;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA850606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 04:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA850606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFeuAgJw
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d854b2c2bbso1145974c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 20:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603524; x=1799208324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsza3egzVS74scovHd2yJ2srLhMufo7W+q24bCwn9oE=;
        b=kFeuAgJwNCtlaeyumy5PEKDUehrnP3gltiNYKAuPTgE8R1tlyoAZPhPLURYAajM+y/
         wCWlV16PSOjJYHXF0oz2Mzt7mnUB6JThR504lxeXxtXP+MGEu4t+31lqXfyJI2yggEEJ
         6z9lq1KRajjBp+pEpe1vywdMjkgHvmi6w4O9t3F6Nz6tPPA0uThqdYqxT0uTnOYmRSqm
         LieoHhQ3wWQSHC6MoXGy5nvboI3Ug/RRYJ5ojvQhf4tcS5uzgwBGoi07/uOhWiSn4Skt
         JiOihj5mzs33bTGonmih0scQzs5gOOdxEjq/kQVXOqZSBl4zC8+wRQX8b6+Tf0AFJhkZ
         yw+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603524; x=1799208324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsza3egzVS74scovHd2yJ2srLhMufo7W+q24bCwn9oE=;
        b=Ea0PysLtmnx6uJSzG4KdxE61Wup7tU3fbcuU6P7XUz7i3QlQBIHvILlCjHkMPgAvkH
         hmxytUMkZEMpl3aa/Cb9uf55joX4aHJ58dbwZSkJ0tdNmFxuYOIoedeykchXwVcfDgrn
         C+ORQg2mXjmwzneU733QKMpSDpQTZMLW8DSb9E6cOLW2jw1SzL5eaGvYDSCWH+hERDgE
         Tsrfl/MeBThZvXFOFa3EbPgGfFxP/3oaB66oKxP+cLk04xI2qbuHsMNmWMbc5HHCD94D
         mOhYtHMI4Qw5DVaf0QI5QOq3n1WxH9VtUDvr7nGqRdd9b79wPKlh1PJ1/Tdxuo+bsJW3
         +RXQ==
X-Forwarded-Encrypted: i=1; AL+hErEcYmWaOp0Kp4gjN///raKoTlS9tNP18T6tMnEZa+RfLBaNOThYVFzQO4w7JqFlJaQHFKX1sFIu8H6jQ4d9vXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIemDt6CoTvF/wZ3IA1RlIiKO8aw5NN9Tpte9dnOkBbNpMDNp
	LkNK1KNI8iuixw+Nbz7owsNm0vOB94g+0TTlZrDsWJVIYat0K7wOwAAY
X-Gm-Gg: AZFdTZf9w5uwA/dLGYj61FdQ8mDQaxZvlNmwuRZIxPQKMZvNLPmLTBgV7XZgN1VE3My
	HEi68wQ0lZ5hfyOxRpW6+G+egis4f6NEQvO3F80HG5VtK/b/23qMksX9uQ4lHI2veRvql5Bmlzn
	ayT4+jTYXle1S+UmVeGCFBUpRAHkoEOkkOf1zsV9BPE43MG9lZ8LBXAOz0lKou/ELnjXX56zFkR
	dvgQpFphs/RFiWJ54/ttQlmdEnRm6WBbR+UOIOitn1iSI7bWNncsKy/KQ5RE5sp2SFr8lpCN+ZH
	hCpft/0OpbFZrSWunjPeXy/MjzDnEqM4dxItVvdLLNHVLdcuiixWN+A0qjrMWCiMZoCNu/sP57g
	EsFhbPbFQXLqarDL0rmX5GGghWINvwYOUfp7pZiLtPrAihfR0aGxNLOKMTcLjHH/5NjxAuikk6v
	CfEgjuMZMovwhNZ+R6DqMN7gVHnZ2PhR4dDWyDDZOHvlQ2tVVNFbjxTNDVuVhTjVkNTf7NoweFg
	OoU4TnSm66+679nmGAOuGYgGMnT4vuI2myUIpTFE//Bd22JtBICZUFR1Of5xRYJslQm/qqTeMoG
	D85M9jLNPdcuJGqHLFWSGZ9EiiDWq7+vrEo5rLciUpDX6w3OKDAMeB8tQZ36FAw4QNVOX7QjgiZ
	ikWaYb/51mS5aeq9KfTPf1rw21Th/+g==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr43245332eec.10.1798603523778;
        Tue, 29 Dec 2026 20:05:23 -0800 (PST)
Received: from localhost.localdomain (177.137.5.47.net11.com.br. [177.137.5.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm55421170eec.2.2026.12.29.20.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:05:23 -0800 (PST)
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
Subject: [PATCH bpf 2/2] selftests/bpf: Test accesses through a pointer that is moved back
Date: Wed, 30 Dec 2026 01:04:59 -0300
Message-ID: <20261230040459.1171-3-augustocesarperin@gmail.com>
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

The offset in the register is or can be negative, and the offset of the
insn makes the access valid. Test the last byte of a map value and of a
packet, the byte after it, and for the map value a byte in front of it.

A write that can reach a bpf_spin_lock has to be rejected. That test fails
if only check_mem_region_access() uses smax.

Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 .../bpf/progs/verifier_direct_packet_access.c | 33 ++++++++++++
 .../selftests/bpf/progs/verifier_spin_lock.c  | 29 +++++++++++
 .../bpf/progs/verifier_value_ptr_arith.c      | 52 +++++++++++++++++++
 3 files changed, 114 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
index bcc2630e02ba..37a6b167b131 100644
--- a/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_direct_packet_access.c
@@ -1363,4 +1363,37 @@ __naked void pkt_refined_id_after_end(void)
 	PKT_TWO_OF_AN_ID(16);
 }
 
+/* 8 bytes are in the packet, r2 is moved to 8 bytes in front of it */
+#define PKT_MOVED_BACK(off)						\
+	asm volatile ("							\
+	r2 = *(u32*)(r1 + %[__sk_buff_data]);				\
+	r3 = *(u32*)(r1 + %[__sk_buff_data_end]);			\
+	r0 = r2;							\
+	r0 += 8;							\
+	if r0 > r3 goto l0_%=;						\
+	r2 += -8;							\
+	r0 = *(u8*)(r2 + " #off ");					\
+l0_%=:	r0 = 0;								\
+	exit;								\
+"	:								\
+	: __imm_const(__sk_buff_data, offsetof(struct __sk_buff, data)),	\
+	  __imm_const(__sk_buff_data_end, offsetof(struct __sk_buff, data_end)) \
+	: __clobber_all)
+
+SEC("tc")
+__description("direct packet access: pointer moved back, last byte")
+__success __retval(0)
+__naked void pkt_moved_back_last_byte(void)
+{
+	PKT_MOVED_BACK(15);
+}
+
+SEC("tc")
+__description("direct packet access: pointer moved back, after the end")
+__failure __msg("invalid access to packet, off=8 size=1")
+__naked void pkt_moved_back_after_end(void)
+{
+	PKT_MOVED_BACK(16);
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_spin_lock.c b/tools/testing/selftests/bpf/progs/verifier_spin_lock.c
index 6853b0de0c89..1205ac31a6cb 100644
--- a/tools/testing/selftests/bpf/progs/verifier_spin_lock.c
+++ b/tools/testing/selftests/bpf/progs/verifier_spin_lock.c
@@ -556,4 +556,33 @@ int bpf_loop_inside_locked_region(void)
 	return 0;
 }
 
+/* The offset of the write is 0..7, the lock is at 4. The offset in r0 is -1..6. */
+SEC("tc")
+__description("spin_lock: write through a pointer that is moved back")
+__failure __msg("bpf_spin_lock cannot be accessed directly by load/store")
+__naked void write_lock_moved_back(void)
+{
+	asm volatile ("					\
+	r6 = *(u32*)(r1 + %[__sk_buff_mark]);		\
+	r1 = 0;						\
+	*(u32*)(r10 - 4) = r1;				\
+	r2 = r10;					\
+	r2 += -4;					\
+	r1 = %[map_spin_lock] ll;			\
+	call %[bpf_map_lookup_elem];			\
+	if r0 == 0 goto l0_%=;				\
+	r6 &= 7;					\
+	r0 += r6;					\
+	r0 += -1;					\
+	r1 = 0;						\
+	*(u8*)(r0 + 1) = r1;				\
+l0_%=:	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_map_lookup_elem),
+	  __imm_addr(map_spin_lock),
+	  __imm_const(__sk_buff_mark, offsetof(struct __sk_buff, mark))
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_value_ptr_arith.c b/tools/testing/selftests/bpf/progs/verifier_value_ptr_arith.c
index 3deafc3a9e0e..322a297436d7 100644
--- a/tools/testing/selftests/bpf/progs/verifier_value_ptr_arith.c
+++ b/tools/testing/selftests/bpf/progs/verifier_value_ptr_arith.c
@@ -1531,4 +1531,56 @@ l0_%=:	r0 = 0;						\
 	: __clobber_all);
 }
 
+/*
+ * r1 is 0..31. The pointer is moved back by 8, thus the offset in the register
+ * can be negative. The offset of the insn makes up for it. The value has 48 bytes.
+ */
+#define VALUE_MOVED_BACK(off)						\
+	asm volatile ("							\
+	r6 = *(u32*)(r1 + %[__sk_buff_mark]);				\
+	r1 = 0;								\
+	*(u32*)(r10 - 4) = r1;						\
+	r2 = r10;							\
+	r2 += -4;							\
+	r1 = %[map_array_48b] ll;					\
+	call %[bpf_map_lookup_elem];					\
+	if r0 == 0 goto l0_%=;						\
+	r1 = r6;							\
+	r1 &= 31;							\
+	r0 += -8;							\
+	r2 = *(u64*)(r0 + 8);						\
+	r0 += r1;							\
+	r2 = *(u8*)(r0 + " #off ");					\
+l0_%=:	r0 = 0;								\
+	exit;								\
+"	:								\
+	: __imm(bpf_map_lookup_elem),					\
+	  __imm_addr(map_array_48b),					\
+	  __imm_const(__sk_buff_mark, offsetof(struct __sk_buff, mark))	\
+	: __clobber_all)
+
+SEC("tc")
+__description("map access: value_ptr moved back, last byte")
+__success __retval(0)
+__naked void value_ptr_moved_back_last_byte(void)
+{
+	VALUE_MOVED_BACK(24);
+}
+
+SEC("tc")
+__description("map access: value_ptr moved back, after the end")
+__failure __msg("R0 max value is outside of the allowed memory range")
+__naked void value_ptr_moved_back_after_end(void)
+{
+	VALUE_MOVED_BACK(25);
+}
+
+SEC("tc")
+__description("map access: value_ptr moved back, before the start")
+__failure __msg("R0 min value is negative")
+__naked void value_ptr_moved_back_before_start(void)
+{
+	VALUE_MOVED_BACK(7);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.98.0

