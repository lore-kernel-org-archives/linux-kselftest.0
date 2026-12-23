Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002728;
	b=dwq9OoE6S4f32Z5fZpthrnHze4nC0vg3OMtlnAb5VLj7nq2RSuFE8oP3+SZIuQCJFqWj
	 SO5SOat3CFa0z1qtHwsTlzyRErHXCdqo+TvTAKDltMHmAnwiOjQIvJ14SAW/ujEbvpxxK
	 1PBjrXXdVbeFtKkMqMHC9T+sQTwS5eUVMePo6CCdgOE1ZgZCwbie2PTjaq7gXDz+BP+TO
	 S6W7arsgVb5ydJiR4iDh3DB424MRJ3kqG1K8S6FgKmTmoIFpfo7Y4xxUTdbBrYfEiPcrl
	 RbrYLYhjhWoH3H4nNNoxMvsNrnwGHydtB6z1fdhGEjHdXDpv1Sx0J5RMsxZIqpRXo1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
	b=1hdv3DZREugcYFpmQOJeJRO/ooOEoeFDbED+pMiumFiB+k034hk3I9hdiH+QFiL5f64o
	 Zs1QEgyQ+Zb0zt5IC2B5D/bVYkARAEKuKtSdRCXwNaQAjPOHJJdJIQCNpR+F8oVmIGmhe
	 dcCroJKylU6oDb7GFiS00dejADXGpudtKpVvEq7IKHLGWFSP8zPnq5zAPn2h7fCK4wwGT
	 eTFRxzY9W16PN3+55lbsbrzEIJmnr4V/OsFjTRIvSgQK6RJtF1k1cgV7lIzLIFf2Eo53I
	 bGP4vl9IA37HSc5VMrmGpQ/ZCezBIDND1yWZBJIwFeo1xLmb5jKKS62MChldDCdRhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T+KeR/U0";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4441606A33B
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 05:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4441606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+KeR/U0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso870317f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798002726; x=1798607526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=T+KeR/U03FGL6+dTzmk4h8kpHsE3VrBCQdAUNB0ulZ+2T0fU2ZJecigsBJrqvu7Vsa
         JcATwhmMQVSi2vBn/EucjbAZdoZ4O8W61JYjHlD7IcT6VL6gz5Z8vqcwCuvJWvLRZZhH
         1+0BIXboJFquSYsZtG2dBdgQS0IgWQn4RmPP3S1t0z5GisyLLgrkGfYtsq+/P51FDxw3
         tI2h/CfDPbjDDFVqOlMsfPHy8GFKmZCwcHYBmzl4kPoMvsaVBXOv4Bk5NIlrZ5NewRqB
         V3DmEfYfsGAU/5omzrvqMFQ3xXVrhCzJdIhqsR6uW3NmNLTBo474ix1IOIsrOef84i1y
         ZkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798002726; x=1798607526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5gnskI+3BUVJlRbCsouKqlvNNHFfOk5FZcTmptJ4QQ=;
        b=wp37aUO+AK8IHbdGdwWUOcqh8Z4clmG6b5LaZ0MXmt9Px3BmpghZsbEHGGTbFRdiXO
         /LPfLauAbHITHGQ3aMUBPNwX0dra/ZC+Ud/KV9Y1TxS82SC/sZ3dresD/gj4s6LNgWQe
         ym28gL45LZ3ksQPrzjelKYgLhMkuXNHoLnl0RSK6fiuYeqUg36InV6QawDB1mSUWc5IG
         ApBScwl26WZyUxzOBMoOex99hnWraGO/wCNwpJ9PViI7GIe815sc8X1gfCq0qhxkrl8K
         h0w+B/7mP278s6upZZ3W06s+TfySJuYLZi13AuWbowxhkLAdjShnDq82l7eNowkA/kD3
         ljEg==
X-Forwarded-Encrypted: i=1; AL+hErGi5WIC//ds4X7s06cdYpzi5wvgqKJqk45fHlzEMNkIrJeJxTHQe0gaCuYr47x6lQ3tThqgXbOwAKY6F6SKSJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7eeErjXn2zVDxguZhq1g0GCOcUQpMR+vpA53yYcF1MT1qfAAr
	TimLJiQZeZvm9Bx8v3GKrCdsDDKuGdj8GcKGehZ6AYyE21A1V8Q4wEhA
X-Gm-Gg: AZFdTZdSOQqbKlCudtfgm3X1hnv4yKoqyYcKec33f9xhHkcPcXOgvjnGAClpFnPV6bq
	2CTD0tTdr+YhM+lbytus4ab9w3HZgecguL4dun3J0rxtOa1/4nQcv290HBMlG/Xb7iHhzCzGovj
	DAKPJNcuA2LLmlzfC11Gmk0ayqBleU08oWL5KVZFEmOVPJ938W2Rk5zhDykHLaSKcagMtz9BNCh
	3TTAeTIgZnn+GFHH0hg5pJyhiEMR0xW4/qICvUaw3F2JuWl2lp1U1m/N4p8C9/w/jL9B5ubh6bQ
	8vzxbQAClhfeacNKu/+T4mdsXdcs0Xp6ijfNJYchdjkQp7KmHXC/cKPdLt583IXl5cGLxSUaK36
	npIrSs94yT1ewc7vUZOhmP0m6nm85+TbHVH8YGh6z2JJT73b7lA0UGre0nTFKRpA+y1k+iBdZKp
	tNT6fgtgSIqy8ns3GEoUm+S4KB1yNjoLDzwJeI2T6U6zVlm/YeNrHV2WTL9k+1LmAGQs0qKTHRB
	rZr9mFFDtOZXgjOrrbC9YguKhNomI5CEKoshdH434xlkFQYO75H9Yss02rm7OThtgnMHKlrsdjc
	hjpa+f8v+BJLfoWIgSIiPJ9RU8A8gs2KM1wraz+WLf4RZ211CtIaXUyhhJ2WwT+eSmFkAeC3+Vl
	q8vqMnHoYFhXHaCmaOzNr8JprSIP74Ovec7ihPozauPdhp1txLCZNN43iqQlLmqgJ1nKJnqXs3V
	mL09EZkL5jppvX/4zfztudvPnFeN2nagFmK5oSq4tTgX0+MInFAoQOkU2V7rTbiO9LLa+zB4hWf
	Ma7cVw40YBPAC1oy8A5KZpamTGThfxKL7B3bJnQbDp6mlVwIRkHJzxR5C/IU7NU+nQSZ+FFVvYI
	3hVKP62Gfg==
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr8045114f8f.6.1798002726075;
        Tue, 22 Dec 2026 21:12:06 -0800 (PST)
Received: from DESKTOP-CFF38A7 (ppp-94-67-74-170.home.otenet.gr. [94.67.74.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm10587120f8f.33.2026.12.22.21.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:12:05 -0800 (PST)
From: nullKratos <jorgeekratos@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	bjorn@kernel.org,
	pulehui@huawei.com,
	shuah@kernel.org
Subject: [RFC PATCH bpf-next v2 6/6] selftests/bpf: Exercise rewrites at instruction page boundaries
Date: Wed, 23 Dec 2026 07:10:31 +0200
Message-ID: <5b4948b5b8dfb4e941539b21f9ff228c890fe9fb.1798001241.git.jorgeekratos@gmail.com>
In-Reply-To: <cover.1798001241.git.jorgeekratos@gmail.com>
References: <cover.1798001241.git.jorgeekratos@gmail.com>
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

Place a map value load before, across and after a page boundary. Follow
it with a subprogram call and check the result after two different map
updates. Include a run of consecutive relocations across the same
boundary.

Derive the boundary from the system page size so the test works with
larger pages.

Signed-off-by: nullKratos <jorgeekratos@gmail.com>
---
 .../selftests/bpf/prog_tests/insn_pages.c     | 82 +++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/insn_pages.c

diff --git a/tools/testing/selftests/bpf/prog_tests/insn_pages.c b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
new file mode 100644
index 0000000000000000000000000000000000000000..bccf6648c5884e501bc7950fea8fa157511ecb38
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/insn_pages.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Check map relocations and subprogram rewrites at instruction page boundaries. */
+#include <test_progs.h>
+
+static void check_map_load(int map_fd, __u32 first, __u32 loads)
+{
+	struct bpf_insn load[] = {
+		BPF_LD_MAP_VALUE(BPF_REG_1, map_fd, sizeof(__u32)),
+		BPF_LDX_MEM(BPF_W, BPF_REG_2, BPF_REG_1, 0),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_6, BPF_REG_2),
+	};
+	struct bpf_insn end[] = {
+		BPF_CALL_REL(2),
+		BPF_ALU64_REG(BPF_ADD, BPF_REG_0, BPF_REG_6),
+		BPF_EXIT_INSN(),
+		BPF_MOV64_IMM(BPF_REG_0, 7),
+		BPF_EXIT_INSN(),
+	};
+	__u32 i, key = 0, value[2] = { 91, 13 };
+	struct bpf_insn *insns, *p;
+	char packet[64] = {};
+	int fd, err;
+
+	LIBBPF_OPTS(bpf_test_run_opts, opts,
+		    .data_in = packet,
+		    .data_size_in = sizeof(packet),
+		    .repeat = 1,
+	);
+
+	insns = calloc(first + loads * ARRAY_SIZE(load) + ARRAY_SIZE(end), sizeof(*insns));
+	if (!ASSERT_OK_PTR(insns, "insns"))
+		return;
+	p = insns;
+	*p++ = BPF_MOV64_IMM(BPF_REG_6, 0);
+	for (i = 1; i < first; i++)
+		*p++ = BPF_ALU64_IMM(BPF_ADD, BPF_REG_6, 1);
+	for (i = 0; i < loads; i++) {
+		memcpy(p, load, sizeof(load));
+		p += ARRAY_SIZE(load);
+	}
+	memcpy(p, end, sizeof(end));
+
+	fd = bpf_prog_load(BPF_PROG_TYPE_SCHED_CLS, NULL, "GPL", insns,
+			   p - insns + ARRAY_SIZE(end), NULL);
+	free(insns);
+	if (!ASSERT_OK_FD(fd, "prog_load"))
+		return;
+
+	/* Both runs must observe the live map at the requested value offset. */
+	for (i = 0; i < 2; i++) {
+		err = bpf_map_update_elem(map_fd, &key, value, BPF_ANY);
+		if (!ASSERT_OK(err, "map_update"))
+			break;
+		err = bpf_prog_test_run_opts(fd, &opts);
+		if (!ASSERT_OK(err, "prog_run"))
+			break;
+		ASSERT_EQ(opts.retval, first - 1 + loads * value[1] + 7, "result");
+		value[1] += 11;
+	}
+	close(fd);
+}
+
+void test_insn_pages(void)
+{
+	__u32 n = getpagesize() / sizeof(struct bpf_insn);
+	int fd;
+
+	fd = bpf_map_create(BPF_MAP_TYPE_ARRAY, NULL, sizeof(__u32), 2 * sizeof(__u32), 1, NULL);
+	if (!ASSERT_OK_FD(fd, "map_create"))
+		return;
+
+	/* The two halves of an LD_IMM64 can occupy different pages. */
+	if (test__start_subtest("before_boundary"))
+		check_map_load(fd, n - 2, 1);
+	if (test__start_subtest("split_pair"))
+		check_map_load(fd, n - 1, 1);
+	if (test__start_subtest("after_boundary"))
+		check_map_load(fd, n, 1);
+	if (test__start_subtest("consecutive_pairs"))
+		check_map_load(fd, n - 1, 33);
+	close(fd);
+}
