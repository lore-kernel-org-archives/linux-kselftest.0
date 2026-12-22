Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904510;
	b=EVr8KdomV54Uv7PS8dgJXMGZIp1iIG89paV8iVmnGoqQ+pboEKEMjXE6feDKyPFSxAli
	 VES4SYWOVkrSfF8L39/lf7jngtM7lrJ+Y0NiVmcnsKbpoyT1zjhX8MKYitf0Ib+9b6Vmv
	 K6if39zZzn3XiAtOG5xCQEVXfHdoUFzUQlkVkjUImzfHPRJXWn3JxcuxKhWNvkHyYAEOL
	 yRCgRmLOyHCGFKn8vp0Qf2W8Z2b/nFS3IoPWjS0WM17wzFHYpH4MtFlSB7JQze/KP+G2U
	 65y1S+trYZPvGXdv8HNENolQksKlx/qPx4KSB+kVhvWH9Ijit0kw14wdArNqEXpTVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
	b=B6HD07/2ErOx74l1wo3VBFPMgF37SH87HJESlgrMnVp5ygHWGkOuj8nkxlq6vKFGo9qn
	 TnMhUHCjg9vm1Z0ErTYFv98imJIR0KFx/av5osH8obi6Ysr1XuRAWfUGpe7u7nE2g7XbX
	 UhdlcSNZ7jXMrHit4GaTiHMjCv1od96anCnA4sGARCLSuWmWcqAfgGscu3Y773MQmGOoa
	 PXHU0Ll8/EIBhqiA3jVk8EaKABJYRgPe5GC1LLROnsZQ3DEObCIumLaY+fGxPRC/ksvgb
	 s1R4TuaHrzgorcawJVkhvBo2OSIgokDKYYKvK3WJsnYcN2IGVfdklaWNP+T0hPEW8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WN3fyssD;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F354606A6A6
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 01:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F354606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WN3fyssD
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2231765ad.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 17:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904509; x=1798509309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
        b=WN3fyssDzoumOvX7uASaIE80kG4ZmILJ1RRusNSqufqq+0D8RvoFGsRxeY7SQoavPb
         Z1GQfLJOWYopuy5PHCM7vuXIrIJiEYPfxEX7EKhtCcNVMmX2izRhYiZRY73JTB0ZXSRW
         Oy0KhVwBjetwt3OlidXuGh/XpN6RV8ECoVAYM93aj+6AeMhuUY4GWYOsnei+e9O8NZPI
         mgupqvYKkqZZbxetcWVAZknSiXKaLOyjSEMaXKHWW5KFy8om113X92oqdpIZNur4Ltqr
         2RioWURFzo9pOjs0/yR/sqQlCZuyCUDhUStM9uO2t/cWoyAeuzGwtU/4QmvIPpBFufye
         0iRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904509; x=1798509309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNc0lJ0HyJMhmdM0IxJIgyvbNJntkqf/TCaat4CkwqM=;
        b=RU4CArahIc1QY+zLBpAFftpXaa8ocIIfuXPMgKgFFAdjtzb2ykX4J5l/3hIXTMWtOM
         xAz8avmodC8nfky8mZo+omHp1mBMMrPSjfNMGiGyJ875+3Kl0uVyyD9j502L3p/L47nJ
         0IloNSw50+qB2sim44d24lKR1jT37HoZoRZkRBBNlff50/Vl0dO5/D8Wx61yQ81GwS1g
         U1vKrqbp17X7cRoRhsLnxWpFwMe4ZviZMpUlPAIgMJIRGreZ7ET2Ul+euPFyjHtzgAoo
         uPNA41lLIsBAoLFbjq/lR+zCVdL2L3lWuQ/g4vpZCvANlMYZVTcqxM5TlPLcMTjP86n5
         FXUg==
X-Forwarded-Encrypted: i=1; AL+hErHbGMFAEu3vya7mh0EdYrsQechN6YUn2sZ+RET3yz5GWML/0f7VPTlkGlhdekunPJwxXAtvhncJfEH0FWe0q1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCzOr6/0cKSWxqJpG6NKji8kUOt/HSK+kF9B9vqDZ/gSRKJDfH
	pEdpoSQbk4SKKv4P5QEALi7Dt0kSBZYtmwLVdXl1Ixy1ih5BSvUUv9rs
X-Gm-Gg: AZFdTZetgoo93VkVU8O90rlRnCA9IMsR9x5lOtJAvMYtEfj/HDYPXfKLe2eKSIyLu9f
	Jxj4OeHrlyiUW1DozeC/LIMYKWYYXeK3fAVjkdiMusdslI6FcSyXovTR32Ht5XD200y2DVw2HUB
	z2G+NA005IJhtB8WDGgRYHtaQIJBjLkFgueDpVqX7aza2MwNG7dh41GFsTY4JzpilpqwNQlIf/f
	S2jEieNUplFl5S4CPtBspoQ9jI3AXskD4l/B8HNtgi34MruNDL4qa9iwKoPykkThCA9H3wBMDKA
	ITxaQVdnv7TN5r4eExLZp77BXoaW7z5gUPcm2bwxje97gsI2ruY91zn3EPb4eseso5GK7bwRHDe
	8wH1m+s49kJlA+fSv2thvr+RoRAwvTWmOePg9R2+B9wKks/wgZbQpUWQmb9Ntu918XEQnmc2ELy
	aXYhFdVGFqffITOO+jnYo25+hpCuuCp3RDVp25khfWTFy02XUjdmie+Ly8xEGBoyaGITISZyWwc
	9Z8yvzYMo6F//OAE2rDbqWBaVv0LQ2igFwtNSZjonuVm0GakHqzpm6eKbmKo7iMTvhgJ8nhMTEe
	uN/xS00duWZMwPVxgb9DMQLyDnGghvFNJiIrV7d9NM80+nuG8EyCLVYxj0U1/jVB5ZqTl9po3PB
	NQywlwK3LMH88pnNjFsX/1garm4vD4C5/nDdnMzREiKHkJniGzn1wKjAu730=
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr4083945ad.4.1797904508830;
        Mon, 21 Dec 2026 17:55:08 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm34880445ad.12.2026.12.21.17.55.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:55:08 -0800 (PST)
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
Subject: [PATCH bpf-next v2 4/6] bpf: Bound a read-only map read at a variable offset
Date: Mon, 21 Dec 2026 17:54:15 -0800
Message-ID: <20261222015417.4167978-5-priya13swarn@gmail.com>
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

A read from a read-only map at a constant offset gets the value stored
there. A read at a variable offset gets an unknown value, even when the
offset spans only a few bytes. clang emits such reads for constant
tables, and for __builtin_ctzll(), which it computes with a de Bruijn
table in .rodata:

  static const u8 c[16] = { 3, 61, 4, 1, ... };   /* all < 64 */
  u8 table[64];
  return table[c[x & 15]];                  r1 += r2 /* r1 = &c */
                                            w1 = *(u8 *)(r1 + 0)
                                            r3 += r1 /* r3 = &table */
                                            w0 = *(u8 *)(r3 + 0)

The second read is rejected: c[x & 15] is only known to be below 256.

When the range of offsets is less than 256 bytes wide, read the value at
each offset of the range that the tnum allows, and give the register the
range of these values. The scan is charged to the verifier's cost.

The range is given only when:

- bypass_spec_v1 is set: under Spectre v1 the pointer may have an offset
  outside its range;
- the map's values can be read (map_direct_value_addr() succeeds, so not
  for an array with more than one entry); otherwise the read gets an
  unknown value, as before.

Two tests of far pointers read a table at two or three offsets and
compare the result with 4, to check that the read is not folded to a
constant. With this patch the compare would be decided and the code the
tests look at removed. So one of the offsets now holds 4:
- far_rodata in verifier_barrier.c: bytes[0] becomes 4;
- far_map_value.c: a map update writes 4 at FAR_OFF - 17 before the map
  is frozen. The update copies the 512 MB value once more in the kernel,
  so the test is skipped on -ENOMEM, as it is when the map cannot be
  created.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c                         | 65 +++++++++++++++++++
 .../selftests/bpf/prog_tests/far_map_value.c  | 25 +++++++
 .../selftests/bpf/progs/verifier_barrier.c    |  7 +-
 3 files changed, 95 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index b4e8c3d9b56..1530c5fa113 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -7753,6 +7753,63 @@ static int check_func_ptr_read(struct bpf_verifier_env *env, struct bpf_reg_stat
 	return -EACCES;
 }
 
+/*
+ * Widest range of offsets, in bytes, for which the verifier reads the value
+ * at each offset of a read from a read-only map at a variable offset.
+ */
+#define RDONLY_READ_MAX_OFFS 256
+
+/*
+ * A read from a read-only map at a variable offset gives one of the values
+ * at the offsets the pointer may have: give the register their range.
+ * Example: a table of 16 bytes, all below 64, read at offset (x & 15)
+ * gives a number in [0, 63].
+ */
+static int mark_rdonly_read_range(struct bpf_verifier_env *env, struct bpf_map *map,
+				  const struct bpf_reg_state *reg, int off, int size,
+				  bool is_ldsx, struct bpf_reg_state *dst)
+{
+	u64 umin = U64_MAX, umax = 0, span = reg_umax(reg) - reg_umin(reg), i;
+	s64 smin = S64_MAX, smax = S64_MIN;
+	u64 addr;
+	int err;
+
+	if (span >= RDONLY_READ_MAX_OFFS)
+		return -ENOENT;
+	/* e.g. -ENOTSUPP for an array with more than one entry */
+	if (map->ops->map_direct_value_addr(map, &addr, 0))
+		return -ENOENT;
+	err = bpf_add_cost_and_check(env, span + 1, BPF_COST_SCAN);
+	if (err)
+		return err;
+	/* check_map_access() has checked every offset of the range */
+	for (i = 0; i <= span; i++) {
+		u64 o = reg_umin(reg) + i, val = 0;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if (bpf_map_direct_read(map, off + o, size, &val, is_ldsx))
+			return -ENOENT;
+		umin = min(umin, val);
+		umax = max(umax, val);
+		smin = min_t(s64, smin, val);
+		smax = max_t(s64, smax, val);
+	}
+	bpf_mark_reg_unknown(dst);
+	if (umin > umax)
+		return 0;
+	if (is_ldsx) {
+		reg_set_srange64(dst, smin, smax);
+		reg_set_srange32(dst, smin, smax);
+	} else {
+		reg_set_urange64(dst, umin, umax);
+		if (size < sizeof(u64))
+			reg_set_urange32(dst, umin, umax);
+	}
+	reg_bounds_sync(dst);
+	return 0;
+}
+
 static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state *reg, int off,
 			      int bpf_size, int value_regno, bool is_ldsx)
 {
@@ -7798,6 +7855,14 @@ static int check_map_mem_read(struct bpf_verifier_env *env, struct bpf_reg_state
 		__mark_reg_known(&regs[value_regno], val);
 		return 0;
 	}
+	/* Under Spectre v1 the pointer may have an offset outside its range */
+	if (bpf_map_is_rdonly(map) && map->ops->map_direct_value_addr &&
+	    env->bypass_spec_v1) {
+		err = mark_rdonly_read_range(env, map, reg, off, size, is_ldsx,
+					     &regs[value_regno]);
+		if (err != -ENOENT)
+			return err;
+	}
 
 reg_unknown:
 	mark_reg_unknown(env, regs, value_regno);
diff --git a/tools/testing/selftests/bpf/prog_tests/far_map_value.c b/tools/testing/selftests/bpf/prog_tests/far_map_value.c
index f2fb2aaaa26..e62ffeaae40 100644
--- a/tools/testing/selftests/bpf/prog_tests/far_map_value.c
+++ b/tools/testing/selftests/bpf/prog_tests/far_map_value.c
@@ -8,6 +8,9 @@
 void serial_test_far_map_value(void)
 {
 	LIBBPF_OPTS(bpf_map_create_opts, opts, .map_flags = BPF_F_RDONLY_PROG);
+	__u32 zero = 0;
+	char *value;
+	int err;
 	struct bpf_insn insns[] = {
 		BPF_LD_MAP_VALUE(BPF_REG_1, 0, FAR_OFF),
 		BPF_ALU64_IMM(BPF_ADD, BPF_REG_1, -16),
@@ -28,6 +31,28 @@ void serial_test_far_map_value(void)
 	}
 	if (!ASSERT_GE(map_fd, 0, "map_create"))
 		return;
+	/*
+	 * The verifier reads r2 at FAR_OFF - 17 or FAR_OFF - 16: a 4 at
+	 * FAR_OFF - 17 keeps 'r2 != r3' undecided.
+	 */
+	value = calloc(1, FAR_OFF + 8);
+	if (!value) {
+		close(map_fd);
+		test__skip();
+		return;
+	}
+	value[FAR_OFF - 17] = 4;
+	err = bpf_map_update_elem(map_fd, &zero, value, 0);
+	free(value);
+	if (err == -ENOMEM) {
+		close(map_fd);
+		test__skip();
+		return;
+	}
+	if (!ASSERT_OK(err, "map_update")) {
+		close(map_fd);
+		return;
+	}
 	ASSERT_OK(bpf_map_freeze(map_fd), "map_freeze");
 	insns[0].imm = map_fd;
 	prog_fd = bpf_prog_load(BPF_PROG_TYPE_SOCKET_FILTER, NULL, "GPL", insns,
diff --git a/tools/testing/selftests/bpf/progs/verifier_barrier.c b/tools/testing/selftests/bpf/progs/verifier_barrier.c
index 0982873ed0c..99be574a35f 100644
--- a/tools/testing/selftests/bpf/progs/verifier_barrier.c
+++ b/tools/testing/selftests/bpf/progs/verifier_barrier.c
@@ -682,9 +682,12 @@ __naked void log_of_speculative_state(void)
 	"exit;");
 }
 
-static const volatile char bytes[4] = { 1, 2, 3, 4 };
+static const volatile char bytes[4] = { 4, 2, 3, 4 };
 
-/* const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug. */
+/*
+ * const_fold.c does not follow 'r3 *= 2'. If it has r2 = 3, then r2 == 4 is a verifier bug.
+ * The verifier reads r2 at offset 0, 1 or 2, so it may be 4 and the compare stays.
+ */
 SEC("socket")
 __description("a far pointer to .rodata that comes back loads no constant")
 __success __retval(0) __xlated("r0 = r2")
-- 
2.53.0

