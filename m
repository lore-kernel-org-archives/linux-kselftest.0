Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294749;
	b=uGIVp+vbeZdEHwU7HYCBFr/ybix8DdQLrVMs+EpB1yhWzNQx5GMJn+Mtr4A0cx5DTbza
	 Mi3UVFRKIrO65mfFKT02zAEtjYqJE0A25dWj4Hq9bZCTK14IV5wTDfie1p75Et2uuQ/BE
	 +2RVnWrwRaHtCb+eGrYGB+mRK2kR+aaQ9yvQ0uQ7b2Nk/qI5mveZVYSrAYV2iQGW+ED2X
	 agqzhVw4cBstMnTwIUjbaS7zwejy5RjE7i3IA58YN/0QzuP7nnYJ3XbuPfRW3tjEMtr0I
	 g6R2CpTVib9sdjlakI6JQ+2mBv9FXS5o6N4ciCSGxjMjDGBe9tiGXynFtyE71eRz4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
	b=suIKcqqutD3WJtrrpt5H7ZRi5yHycK1gm625dkrpiHlKA8Q6ekNJ3VsKMD2reb5Hs509
	 0V+mnkWc2dj5bOtCwWCwT3wG/7s42fnlr9J1B/f+q5ypMnzxzV44y1MLD/Dt314gr6C1v
	 E/t0UMFNnuzyeGC9f9qb1Z0pks5BFKu7J5bG8DMaXe5mUIgabDQDjIvKrUCrj+CwZWnHG
	 xttUwEYfIIeqOHr59uqiqLatEkvPPu8rhUT3eVz+sTbQ6mvBgLz1CE2A1iD++3X6py97D
	 57R8Z6+qSX9td+ywmqZFnArx6qj3BgUDu9qTvUbzGRkQISbC9SuDE6yhF/hkHXi3AAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spp50K3M;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4250C606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4250C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Spp50K3M
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso32606305e9.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294748; x=1798899548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
        b=Spp50K3MYNPMkB71SDiGLkhnZ9f369L/n+8pzI01nJtS/TWHktspkrV7WE3oAzgl5v
         pd2na6828MdaXxdHR9hVcPCRed6yurl4jcc6PoYe4ipwLR7+YP4aLYo64NLsM+0SnVUs
         95F62BkpIXLVlyBdRLGM3g5gmaU8PRPyqxBUZrEdI9zviYhiwatcyegPi24ZpoTJOPjv
         q6hJTKjsi04L3fb7Mchk0SAUOnF52iTAkeN36d1vfz4+VmIvPCLc1lnkp0aHg2s+xRMZ
         +yycP3If32sMMKsiy2Jo/eEeOxDmvt8JcAFGRnhEyWlZUfArHemnbkCFkmLcaoTA1js2
         XlvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294748; x=1798899548;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRrPmzyz5b9tdkTF4EnXt9jfXQ3hja6fR2HARd9yo+E=;
        b=skLXZMzuapYyZaT9k77haYWmHUfkJyZrtVBQNdbNY8faa3TKU3E48ceNkcQT+jIGr+
         at4Uy0pygcZ2r8477jf5yBWOTu042Fs6Hvew5WMWl8KdwMuQmXG+0JzsnTywnQ+dLqYM
         +p/6n0bKEdulk1oMDD+ry09qYJj7ezWsjBo20h/I/uHI0IMHJ3cO6S49do8JNgbiXNWr
         TtzsmVXYXNZISIRGLnWHa2mjlhnk7swKcyj7WhbIo8koHK8aNpJQ+3A11BK/CAZzhf8n
         cZf5CMeSRbd9Fy7+p8NkNeYh66ysfN9/Hwd35wEZkO3utK9JmVIt5qd4MwXPBltIIUy+
         zqdw==
X-Forwarded-Encrypted: i=1; AL+hErHxUjlWI9mm/0yi3lFSCzxCOpnVFUwCKI5UYrdpmKeMxHpG2E24gjD5n9G1gbecsurhMH36/OiyCvoixZe+orM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH66pfG6VxCJXoA3j9y4KR2Gm1mRBI5nb0HeSnrX78/w+JQdPCl
	zYeg7b7ik7ZgdKdjFsMWYneVedq69yW7HmK53MSJ6z6hyvHirMOuislS
X-Gm-Gg: AZFdTZcm0TwYcGsMketW/plNI4J+L0cRKFtIr+8JTlBAj1v6pojbTRwD62tXnJ8F1RG
	3WQncdW1CJDo9qRoQK1ON+yWn8YSV3hK6yodJ8VLPS5rMRJr9Rbjn/N0YKHzUsLK5KnqOkQ+eMS
	yNM+2GfFD69bwlZRW2doIDnJwXhd7iW/sma/lDcpe+qZpkjPfuaFvuTR1hfkRDr3HEJMBax9Ung
	VUTiBHmNZxU46BZw7gxbZfllV948QgbwqN4m4DAWdEPDvDr00JZFRAIaqy9uH0QgpFkFj4msKYe
	L79fOH7h8FqC0RauN2W5w+w2vc83EFHaBxzyOoudxYfqKy5S814dZPh5ClSh1KBAf6+tDazPNur
	doCVNpiMWuxIfsri6qhrXeA742OfWAGANFPFH2D3QG5g0LGlbjm/b0z8aPbgAntBLybYBilMZeH
	ClCV0hLz6UO4DyezVC9C0JESXtilaQ+bqnotgopwjg4b49Uy3xcy1cwZ6YURienGGyG3HpCJm1c
	lePYQiukLlhrxfI2HXQcGUMYq9c41KfK4HZ+UNYRbOhCCYy++PQ6SNs4CAoX16HT2d9HciqRi0O
	ox7a/JGHNe0gyxfn2QWIeZ7mlSJNl23rlo7qDwlMnlbmu1Y8HKtJ1uiOqCwJ6C9wv/btxfn5hCl
	nuEuGqRudNCWmBqdDTh//ESTNfq0WVYhP8uelIffjvB0K4+BqwX1p4R+SNQ==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr224188635e9.9.1798294747619;
        Sat, 26 Dec 2026 06:19:07 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm280785555e9.10.2026.12.26.06.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:19:07 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf] selftests/bpf: libarena: Fix flaky asan_test_buddy_uaf
Date: Sat, 26 Dec 2026 14:18:51 +0000
Message-ID: <20261226141851.255364-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

On a busy host the test sometimes fails with -ECANCELED:

  run_libarena_asan_test:FAIL:asan_test_buddy_uaf unexpected error: -125

The test writes to every byte of the blocks that it freed, and each write
prints an ASAN report. With PROVE_LOCKING the 18352 reports take about
105 ms on an idle host. On a busy host they can exceed the 256 ms limit of
may_goto. Since the commit below, the kernel then cancels the program.

A free poisons whole granules of 8 bytes, so write to one byte of each
granule. This checks the same shadow bytes in about 15 ms.

With three VMs on an 8 core host, the test failed in 16 of 75 runs before
this change and in 0 of 75 runs after it.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c     | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c b/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
index 3266a28f53d7..9c95fc790312 100644
--- a/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
+++ b/tools/testing/selftests/bpf/libarena/selftests/test_asan_buddy.bpf.c
@@ -99,7 +99,8 @@ __weak int asan_test_buddy_uaf_single(size_t alloc_size)
 
 	buddy_free(&buddy, mem);
 
-	for (i = zero; i < alloc_size && can_loop; i++) {
+	/* Each write prints a slow report, so write once per granule. */
+	for (i = zero; i < alloc_size && can_loop; i += ASAN_SHADOW_SCALE) {
 		ret = asan_test_buddy_byte(mem, i, true);
 		if (ret)
 			return ret;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

