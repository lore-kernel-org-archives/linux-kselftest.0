Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311095;
	b=pE3lH4pr5zXqTnFZiLf9eN2Ql1+Feuk8D8KSGeRZFYkqFMM9iNf1fDSN0thLsCEUgaki
	 vkdYIi302HaH2UjjhANQydRNzc1YdZ5Co0zcuLJ+zZxzF/UwC9lwVaPaQLUKB21FzLrOY
	 t46YJpzBwUZ7bGbhJEYyLadXenrxHA/nljZogaZ6v8AW+UTfEvYIcwWtPOWIztdPoi7NJ
	 R6+cisLznIw3JILTT3L3hKymb8swHk7zAJCFT1kAyOEt33aAUbp0WpH6Xx4FeULmmENCa
	 MCxH2jvNP05mINmN0qgWoxenrZrxiHqZZ0GZamobXcHjIHD0AJt2IyKnBQHKAa9uXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
	b=ywxcC0S8aT+t2dscD+ZPyZ0eAM8g/WHIMFXLbUbOoVmfY4mYZnG76qcPUiY8Hazlzu3C
	 7oPCJcx3bj0qK9j0g+tqQHYBtkbPvNy+A4OAGp2/GXdqo7OHWl9xK03TBBO9nTtw40Ail
	 3Zu0xfaVxSBObPb7253Mk1GYggmP/ELJlrzyd3yaJXU5JRqIO/ssjWFuQFrSQMbCg8gTZ
	 Nl8OnEfsryPKs0XxQAyfWVOgDDuxDeDHp9IyGNrqKPsfYJx0vjC7PEm/v5mXIjRqCgszQ
	 5t7mIGACOQztBTCgQ19wjRLU8hpQyyuo05j+qhgo9NBgm6NNHaScsdxhbq6ZJ98XxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAzdecMx;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0D5606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 05:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAzdecMx
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f402a5e13bso2129825ad.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 21:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311094; x=1797915894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
        b=OAzdecMxPOqrxAXczhfyyETVdrLu/aNO24fcK5QaxxfHfSD7f25wB6HSVE8wyxgZn4
         wL6XxDb4/QrYVpFBAegZze65CvLU87mLi+rJ56QCEiOdqmKTtOWsVDpL34fYH2QbJjte
         9e6Fj4o+23NmXknpVVkNuBFhxmWCQrhDKJfNSkR7ymkcjfTmHN0ee0zsZ0W85IGhv1Es
         bjaPQq4YkmnZwKZwPwTmLs84wDSlM9xbdrkgu3WgGgmkY/G5klxDtKoEJGLGvcV3drLk
         cyS4/1w+OEyP3J2l+s5Ovd4DatUEFeeYyBqUF99VeiKVRqmdvXAcawouh0G5hBKyyK4v
         noEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311094; x=1797915894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a8QPpsE/AfKaLSCSHsQO2kEkll+LCiXexJ5kykDJL0c=;
        b=cNdUPXNV5X5Z5PdKPX1+Pokl9KAG9nmpJvAYbPWMgFiDvLFwXPMJKzTMhc7Rle76cV
         JDJNKjDjl6OwN3EI8BTSrJjjfOgN6u9TgKBf3yCy3Y0QbwSGgAg7ynsnBGxp8FmHMFlT
         Qh41fzoDe98LduzS0t0tOdEspOIbhxbSKTIKTfB1DB5baEEbnEdDxWIvJuTaDKD6jt3L
         PI4F1SoKFSN7A4Xr7Fv6FV4n5u4QezMHpyzeUmP5HrhHB1RQmg/IEwX0Nk73I1aJTOuU
         no2VzoD8T5/7GtE4ACUMznxdZMoRFRqGUUMtucASqi78h7hN7U/kWWywz/LWVObD60cx
         jtAA==
X-Forwarded-Encrypted: i=1; AL+hErFp29zjyUiNuWIxaQzHow3bvRDNj5G45TdkJwhEghTJBqZqHq+ZDplf+SbKg+0aQxRHmkLc6ZF2fWpnOjE6lBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHXzTGjdr0QQ5Vl/Jj5vkVHAr1Pf6B4oA1G6vqKVw4tU9mtl6R
	2PQ8nIsxUYOrMEi3VS6Cx2duDdk/6TRAumMGc1KSZmA7LY2YCZJjN8tq
X-Gm-Gg: AZFdTZfwoBE7+QMKY64o60pEN2m7UaDQEYRczrpRpemH19pRutfgvKjJ4SgMZw1aBL/
	qmXnQYkEYqCBnnsCzWV5nEwz3Cy8qMgcHSua/Bt0VEQ1CYofzF9G7Monstm5YjO7wQ4DY22/ahA
	Y1lp6lGcpl4uG2ASRL5oetaJxz3Ux8VQjlCYC69MBF6sHviZ5/LoGUwaNB85sK4Fbpd2itAlXY9
	PPPJ/tIx8BhhWtfeikQlqPECqcJXS44hB6RJPgljArZj7xxVwsdWHol108o+VPP3QIOM0ExpnI1
	3JOZdxWZzSOJCmKH33RUTrpirjXLkXyJPAXSV6RL8JDaoqy5jmbYetTvEbGNtpSWeLvntK0dQmU
	QXzuMWXeb4YBcjy7eL8IVuRpuKgOXW0uWLyL2sVIX8Q2jiwkl/jF6yHK789uTF8lz7wtqweWbBb
	KK1NdqCModso+T1EAlF3QPl9NVYKdF8Ip751gzIasKhmRYU7xc+aSVVqUfURSjykocSDsflO+o+
	AHGAm2NBa8rSdthOGmDdjX5TVUu+vbMdbLiOvba4xboGMHkj/kXojCyblKplzrFwiQGuuFvyUsv
	tlFzQfd1flHQVjNtiGVM0KgcVLB4uPrA7sbCYdicpx3Sag==
X-Received: by 2002:a17:902:d542:b0:2ed:2b2f:8632 with SMTP id d9443c01a7336-2f4a92b56a4mr72319435ad.22.1797311094009;
        Mon, 14 Dec 2026 21:04:54 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:53 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test BTF dedup of a recursive typedef
Date: Tue, 15 Dec 2026 12:02:55 +0700
Message-ID: <20261215050257.8235-3-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215050257.8235-1-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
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

Add a dedup_typedef_cycle subtest to btf_dedup_split. It uses Go-style
"type P *P" (typedef P -> PTR -> P) in a shape where dedup compares two
copies of P with btf_dedup_identical_types(), and checks the deduped
result.

Without the previous patch btf__dedup() does not return on this input.

Signed-off-by: Ahmad Wicaksono <supersonix03@gmail.com>
---
 .../selftests/bpf/prog_tests/btf_dedup_split.c     | 55 ++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
index 5c15a6b7f4..c183ff3752 100644
--- a/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
+++ b/tools/testing/selftests/bpf/prog_tests/btf_dedup_split.c
@@ -668,6 +668,59 @@ static void test_split_loc(void)
 	btf__free(btf1);
 }
 
+/*
+ * Go can form a type cycle through a typedef, e.g. "type P *P". Struct [5]
+ * is checked against struct [4] before the copies of P are deduped: member
+ * 'a' records [6] as the hypothetical equivalent of [2], so member 'b'
+ * compares [6] with [8] structurally, following P -> PTR -> P.
+ */
+static void test_dedup_typedef_cycle(void)
+{
+	struct btf *btf;
+	int err;
+
+	btf = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf, "empty_btf"))
+		return;
+
+	btf__add_int(btf, "int", 4, BTF_INT_SIGNED);	/* [1] int */
+	btf__add_typedef(btf, "P", 3);			/* [2] typedef P */
+	btf__add_ptr(btf, 2);				/* [3] ptr to P */
+	btf__add_struct(btf, "s", 16);			/* [4] struct s */
+	btf__add_field(btf, "a", 2, 0, 0);
+	btf__add_field(btf, "b", 2, 64, 0);
+	btf__add_struct(btf, "s", 16);			/* [5] struct s */
+	btf__add_field(btf, "a", 6, 0, 0);
+	btf__add_field(btf, "b", 8, 64, 0);
+	btf__add_typedef(btf, "P", 7);			/* [6] typedef P */
+	btf__add_ptr(btf, 6);				/* [7] ptr to P */
+	btf__add_typedef(btf, "P", 9);			/* [8] typedef P */
+	btf__add_ptr(btf, 8);				/* [9] ptr to P */
+
+	err = btf__dedup(btf, NULL);
+	if (!ASSERT_OK(err, "btf_dedup"))
+		goto cleanup;
+
+	/*
+	 * The two structs are kept apart because the structural comparison
+	 * gives up at its depth limit, but all copies of P are merged.
+	 */
+	VALIDATE_RAW_BTF(
+			btf,
+			"[1] INT 'int' size=4 bits_offset=0 nr_bits=32 encoding=SIGNED",
+			"[2] TYPEDEF 'P' type_id=3",
+			"[3] PTR '(anon)' type_id=2",
+			"[4] STRUCT 's' size=16 vlen=2\n"
+			"\t'a' type_id=2 bits_offset=0\n"
+			"\t'b' type_id=2 bits_offset=64",
+			"[5] STRUCT 's' size=16 vlen=2\n"
+			"\t'a' type_id=2 bits_offset=0\n"
+			"\t'b' type_id=2 bits_offset=64");
+
+cleanup:
+	btf__free(btf);
+}
+
 void test_btf_dedup_split()
 {
 	if (test__start_subtest("split_simple"))
@@ -682,4 +735,6 @@ void test_btf_dedup_split()
 		test_split_module();
 	if (test__start_subtest("split_loc"))
 		test_split_loc();
+	if (test__start_subtest("dedup_typedef_cycle"))
+		test_dedup_typedef_cycle();
 }
-- 
2.43.0

