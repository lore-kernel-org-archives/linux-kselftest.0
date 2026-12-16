Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385329;
	b=1VGzdcFhc0SWIhIUQUGunZZiPFOmw8cSrA4bt6L8fJkb5SYSpPjGevTLBWCwHWGmHAJW
	 gQE4/WrDVBS/kutQESc9IqNjQ/RA12Ed8xu+SvRjAz9y/5j1xpONHT9j+v4e8FCkAc/qw
	 n0o7W4XjHmvVhs5QZkI0JamhiFEkuz7XUpG+2OlKTBgmfp3IuGTiPQCCvHmgPiPNdyrps
	 kzxsBfk+QoFScXFxEdrx+jNRSSsaL/TUcaKVhDAju9CRjEHIs3C6rTJ4lzxJQJn9Fv6JY
	 a8Zom/uMy9MCO1W0TYNjrNyVeHtMv05BRK7/zBnimma5jnB2vO2EAMaKzuEoeuD5h7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385329;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
	b=dAjP7pgvP6lAGZtKTkdafYicN+v8WhBErs6xp7KqgnWUDkCfnM21Kxl6GwXJ8JK4Dw+o
	 XoYE4qpiADwIFiM+z+8WyD+ziJ7XNw5tUk/sDc1VawkTIVHAybr/hXTV0s/fZM6OEyxWO
	 46JBkquC8W3gq2BJ8z1n0zjddlO8sS8fhRHim3b3mzTVhSu7VCocFXeSaGpuzqYZ/Esxt
	 TPK4YVt488qD919sUMenfjWJG+7cOIb33jOOjjOer+guDdzO1pz3ge2yXKHcvngUlATjB
	 ukJ7KaLJyLt72lbu/l62ra7yfWBK4ObwcyGcXxLnciu52IOrcdgiLIXAgjsVISUX3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D775606A33A
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D775606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55e6cf94434so12959631cf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:42:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385326; x=1797990126;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEu9Ff+bthd6wmFYG5y9t3IkrYtW3HY1tUr9T/BElNQ=;
        b=D72VJ3b384N+OkcARhSX3eIZG8XhboDQwCtyC0btXxMdGCr7uxb/nDTnKP9x97Z2Hi
         +XjD3O/jmp/xcprfLjoUuO2fdYmSwFJv7Wa60wglsdmYApdTOnXe81OZgYlGNMptKJEs
         5kpRmWGS0N6lA+L8mazXiSibp45DQUbzhjAtuPPpyUzi1Siw8kdqmJZBeUHLn1kb/7vK
         1rdLy1hVa8GSghA3Ng9yJ1hGk4PntIFYTZUShiv2ESsIfSlvBUWR1QkLYJeqG3/CmhfZ
         xuDvNIFjXLyMP9dkuOwMRMNDhlDRlq72MCTUGSJgIFBK9gzpxjzMSBuRQeh1zIR1YPhq
         xIhg==
X-Gm-Message-State: AB4q+uGmdO0//5aqvldlqozITxDrJJA/iTbugWrVDT270fEN0eBgh+c9
	jYH/mnei2Dqqg0W4JJJm3Zr+/Wg7T7nOmT4Xy7eUHLbG5HEHMD7S6gfb
X-Gm-Gg: AZFdTZe/i0kEaXa5ngjKYtUUPhqsi+vFSxPV+Iyx+X3wgTqI/P1bAFp7Z6Z1DuHGef9
	p3sM+Ne7DxJ2lnCfShrk8FvF94mGBc2gpjEZgetJkbEWJIl3euVlDp4vbxvjVxNne+vak8wygKZ
	PSw94TK6dtBTUETRhXkhvQWZepE6K59cuv2cqzSss4r34MAQA+loYtLtj3zesgp2rub5pFh6KSE
	Bt2IJk6Z4LrdSWrNeyxLWw/xRVjKq6Pf7BYYqCLv6kqe5XCfyEgirzfld3A4r1dnCOEJs9Y5iG4
	ZQYSh5LDKt2jPrKv+cwH+xMLP++INOOv9fzV96hkh8lfLEusjYmHzfx6Fg5pgRB461l8TDbz3rX
	pi+p0DtNVOhgHekYMf4RZ6Ht2477OqpzgkSSiABzxpT3ZF71ro125XGiLP0m0VOA4dfTOxPyVGJ
	MX3YWi8EDFjxwBa0OM/lZrVFOKEbLyF8hXSVHe46B+enVuzkxajP3bSXENFx+XTiYVyq0qTrCGi
	q+NounYB+o7WOkiDUc48+8x51cTqy6fYqIZQ2WYIkD+cmW/MB+IXW4NzZSnIQukiLGdH7XZNGll
	3HnAv7Kxsd76E1yw1mubm72/1RhtPPRlzL6pn4+vbqHRI+RtvftNB9hY2XW9N96NB9YyxQjkfMg
	H3bVvUjd6QfDu4/5Xub94tVtA3Y5UpcGF21xJRf+twS8w9hb+9jXZVs9gQ6W2YeR8K+YqN8v36Q
	==
X-Received: by 2002:a05:622a:4c1a:b0:535:a5fb:6459 with SMTP id d75a77b69052e-5603ffb7dd1mr9979221cf.68.1797385325483;
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm8127881cf.15.2026.12.15.17.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:05 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:12 -0500
Subject: [PATCH bpf-next v4 5/5] selftests/bpf: Verify ringbuf callback
 semantics
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-5-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3319; i=tamird@kernel.org;
 h=from:subject:message-id; bh=fM+AtHHMVF3vlz89cUHYr8aGbQi82HHju3rByrUhDfk=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKennsndetf7XW7Z1O4FhWffCBekPnNxKGjK+hix
 JT8MrmWjoksDGJcDJZiiiyJoof2pqfe3iOb+e44zBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 aKRjoGPMwMUpAFNtKcHI8GznUivjMIEDcVtf3LujlvWL66wx391JBj4h15ecL33VeJLhf2yqXeQ
 k+Zl79gj4dT/MzJX9PXfJv5bpATccP+/SKUrjZQAA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Callback consumption ignores positive return values and publishes each
record's consumer position before invoking the next callback. Both
behaviors must survive changes to the consumption core.

Record these behaviors in ringbuf_n. Use an explicitly padded userspace
sample and a fixed-width BPF global value to match the BPF target's
64-bit layout on 32-bit systems.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c   | 34 +++++++++++++++++++---
 tools/testing/selftests/bpf/progs/test_ringbuf_n.c |  2 +-
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 2d5f03674df8..6a513037123f 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -472,13 +472,35 @@ static void ringbuf_subtest(void)
 /* Sample value to verify the callback validity */
 #define SAMPLE_VALUE	42L
 
+/* Match the BPF target's 64-bit long and padding. */
+struct sample_n {
+	int pid;
+	int pad;
+	__s64 value;
+	char comm[16];
+};
+
+struct process_n_ctx {
+	struct ring *ring;
+	unsigned long consumer_pos;
+	int callback_count;
+};
+
 static int process_n_sample(void *ctx, void *data, size_t len)
 {
-	struct sample *s = data;
+	struct process_n_ctx *callback_ctx = ctx;
+	struct sample_n *s = data;
+	unsigned long consumer_pos;
 
 	ASSERT_EQ(s->value, SAMPLE_VALUE, "sample_value");
-
-	return 0;
+	consumer_pos = ring__consumer_pos(callback_ctx->ring);
+	if (callback_ctx->callback_count)
+		ASSERT_GT(consumer_pos, callback_ctx->consumer_pos,
+			  "callback_consumer_pos");
+	callback_ctx->consumer_pos = consumer_pos;
+	callback_ctx->callback_count++;
+
+	return 1;
 }
 
 static int process_noop_sample(void *ctx, void *data, size_t len)
@@ -675,8 +697,9 @@ static void ringbuf_n_subtest(void)
 	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
 		return;
 
+	struct process_n_ctx callback_ctx = {};
 	ringbuf = ring_buffer__new(skel_n->maps.ringbuf.map_fd,
-				   process_n_sample, NULL, NULL);
+				   process_n_sample, &callback_ctx, NULL);
 	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
 		return;
 
@@ -693,6 +716,7 @@ static void ringbuf_n_subtest(void)
 
 	if (!ASSERT_OK_PTR(ring, "ring_buffer__ring"))
 		return;
+	callback_ctx.ring = ring;
 
 	err = ring_buffer__consume_n(ringbuf, 0);
 	if (!ASSERT_EQ(err, 0, "ringbuf_consume_zero"))
@@ -708,6 +732,8 @@ static void ringbuf_n_subtest(void)
 		if (!ASSERT_EQ(err, N_SAMPLES, "rb_consume"))
 			return;
 	}
+	ASSERT_EQ(callback_ctx.callback_count, N_TOT_SAMPLES,
+		  "positive_callback");
 }
 
 static int process_map_key_sample(void *ctx, void *data, size_t len)
diff --git a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
index 8669eb42dbe0..a95d4f597175 100644
--- a/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
+++ b/tools/testing/selftests/bpf/progs/test_ringbuf_n.c
@@ -22,7 +22,7 @@ struct {
 } ringbuf SEC(".maps");
 
 int pid = 0;
-long value = 0;
+__s64 value = 0;
 
 SEC("fentry/" SYS_PREFIX "sys_getpgid")
 int test_ringbuf_n(void *ctx)

-- 
2.56.1

