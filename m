Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367601;
	b=USMv/H+7Kc4Hm3GNsVMGXc32R0vHkmSkqqpHiqAV9AWRWeptfcSD8JX+oT8Yvzs/hChl
	 AbtAIiLI37ncJ2xBfm7PV9Nvd3rkX0ZJMgcb04okrV8r3wjArb0BW8sUaQBdUoR8CYgRO
	 NWJfdPfnDOcK8Ro+dpTjXnw7tQPvY9ykmV8OA8zqeWmN4soInmmFRB2unpwwWb0g6oBpq
	 60uusFQkwkD04VdLfQbOZu/6VubsZh8dcAo/ujPJjWknASwbNoBUWTy/EckFGfHaJwsih
	 7aYrDAWo0mW/n4N0ng2POmrFQUx98I05QnCcU8FcvCui5oIyrEN5vYqJmNx4QF9uxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
	b=xDTD2ftNxf3284IhiR9Mv7mXKsNFgnWKRIwsiAvtWyLqCJpGztLJbRAjyGSmUdmgyfJv
	 v6h/MNwW3BCy0YdUlPAtNyTAaU7yGmKPQ82NQQH9cqJFBcYGX8C0TAhkS2ctrknahg6Hs
	 hd1VAiBMFHCM18qYzNMl7I1pSNnlUNHvN+bx8MoEYX9/b3a/ugyzoCqYcox8KZXv6o46X
	 qfhjdMyulGTMGGTH2s7heg6COLle9Tcr2zAYlUMgxXLeXZ8brs0wb8Nyw1gCaDPWx42SF
	 s0V0SiIFhusmigCJgsFU5L51hZsyiWBhweSP3XYPLv37ELWcIBi0nTRl+xRHS1g9L1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpzwiYr1;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D5E606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 07:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpzwiYr1
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so446074b3a.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 23:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367599; x=1796972399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
        b=CpzwiYr1yJ7Gwopj+6XpfJTk17AZglDbhRulvCxA/r83R12CzhrHfqd64Vpd9manrT
         wy3DReLx8HeBSwdQUpkrjU/26m8mf69Snvb0S2fKTBRyzUITeH0bUsXkPMRi+JtBwkLP
         wZNTWUCR5b1yQ2q2J3hIRGpyDvnY1UffYcFYOmr7fN5Qw8PuFjepFcATX3lfujhft7dR
         jV/1bpEBEv4SKI504zZkddfKOvs/t+yIfkJDMzwlPPpceUFPYMuv8o9Jy/+viyC2ex/D
         fsp/GLbS6MrrNuipko7XHwK3OFssTSCHAEULWU773Z3bM+NGy+SJ8utjGjvt07Wu827b
         F6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367599; x=1796972399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/X/1omRLca0ck+96rBPsuT3wtniEgIrwD2UKGlevkg=;
        b=ukyV03F7zfAT1JxIFz20l1PEf/kXf7/CVmlY9kk/EEcAypW2g09K1OJitjzh4OIVVx
         q/V4APGwxuWb9Hx6Dw6IsA+uQ9K2KWOOClyA5BDKSrClJkiCdB7WxE/mYTIZ/BYYOXQX
         C+yev36yXQQeYDzFjxzMUopzckbMJ0gUUFcok9z6vMBq/hGkKZauHd2Nczc81YGphT7V
         XqPL6trBRoc5cCP+kvF447miLiAU1IqWtQz+n8mqXosd29oGzZEo9zUE5qP3LAXFtHG2
         musJjwjj8Nnj45MLupKq4ael39yQKorpq0+FUMfJMJ6lFQvtivvxoF8/D4GRdPXZx3vG
         78Yg==
X-Gm-Message-State: APuU4Z/ha+iavC7FfcM3nFXwaGyuyIEdgSxyKmg35eopUnJV3OeLYbge
	wKhkRcI5LVEefu1VRvMeZ40O5lUX1A/9oRarVEy3Zv6d+uQ6siy3Ny+5
X-Gm-Gg: AZFdTZcPZbPndAUbCbVVAjIEQpBmpe2ONuE8ZICGL0CFden+pKY93ilh746bPPIByS+
	QeOkoVwgJD/0CUIxoItm4HkJMnSvLh4aZNiFymUEivc2vJcx5Gw0FnN2IoooMazYZY4dXO4fjIk
	MMmFMKcx3+S9AnIQXm2XJlP5sBFloChgajZj75597lEjsxc67UvNGNMBmOhTG0P59aD2Wk0Q3yZ
	6604Y+ANs50GQSzAHcCYTsY9OEV+zbnAmUJ34xbsVpjvdZPVKGMGPiFniYv0S3kqLSSJwtQgEn/
	silo0twWzsp2RhS7SzEh416SEc8mWRBzkOqIyQfiW0nsHVXo6KaVjzfQH5QkUwBojiV5T8m6kv2
	hJrPHdF8IKChPTXg665rLMJZ4LS+j5Ad1cnzXEYMuchxwat2eRn5Sc6BsyhsYjs+LnGCwUBGJoD
	qNPZl19EVr8mkzKErpu589U/Jg3uZ0sDSv3eE4Rleq9i2B2L3zpILrtPW7HNAQTpFXzKJBW5skZ
	w4CT9TjSIhp4koWGO/HQFTVDzCv5CSS5iFXDArJEnRCQ3FWjFj0dM+7b/4N12aKVKJRHcNDC4Hl
	MMrIGHEnwl4Hgzd7dE6TQF+ZyYdCjlpImAqR/a2s9YpjDlTUF+6J1I8=
X-Received: by 2002:a05:6a00:10d3:b0:89e:43ee:6541 with SMTP id d2e1a72fcca58-8de2d42ec09mr1122743b3a.34.1796367599427;
        Thu, 03 Dec 2026 22:59:59 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm846019b3a.16.2026.12.03.22.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:59:59 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	deso@posteo.net
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Cover CO-RE integer type differences
Date: Fri,  4 Dec 2026 14:59:06 +0800
Message-ID: <20261204065906.1256-3-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261204065906.1256-1-denghaowen59@gmail.com>
References: <20261204065906.1256-1-denghaowen59@gmail.com>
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

Use long long in the type_based___diff fixture where the BPF program
expects long. On 64-bit targets these have the same size and signedness
but different BTF names.

Include the comm array in the local task_struct for the kernel case so
it checks matching plain char array elements across the BPF and kernel
builds.

Codex assisted with applying the two test changes from the review and
running the CO-RE regression tests.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
---
 tools/testing/selftests/bpf/progs/core_reloc_types.h       | 2 +-
 tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 6d758e74b..d8b4b5207 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -990,7 +990,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601dc..31e6f4ba3 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -37,6 +37,7 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 
-- 
2.43.0

