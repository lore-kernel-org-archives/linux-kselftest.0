Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298307;
	b=Eg8XoMpzSBH2a7S8viNnFKTssMaRR9p9gGFc2JERK/bj+AZ0tgG7Xl/km/4IHk1kX0Ld
	 vvqWot68rDsJAwP3uH1y8DvngxrHPl3bGcqO6Ebc1xwp+WLnnzF8GDoUDO2SAqOBnICQ+
	 ZR12SWVshxqIOSIZtdPhQZvBZgLhzX4SMWd15fwpsJv+hw8aov6SCwGTJNVzErZ/JNYMN
	 94eNt4IMj+Gh7F2aomGhx+46OUEnWEbikTDBeF57dv9lo9yajS5lje9rJmPXa/aWZ3P1p
	 taDqB3Kkge7xc3fCjBUUTg4+uP4a7+mQjfBNKFWm04yIjPbmHFVxckHsgbXIPMA3Vhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
	b=NVYyMWXmbQZu5dLYG7QetNAqfSDXyAAULvn6lu3tz0cP+rcsRbepPuQCpmQrEvscjc0n
	 lANXjPIb4NIwHrNYf5O8NI9OT31HRjt0PQFTvALTwxwM+RqkbL5PGLLkNJ/OWCFcxMH9X
	 FMi/FaFL72+FTERMiMZOnGBXF588nOxdfq0JjGiYMUzOTNuMc3cgwLVvbebUwqmqlAX6X
	 bXaGuVmvswT++jFzjFUr2oL7XnP7l99/Exnt1idgLCTg2i37vEOVdWijrozDYRRInxJDM
	 gcbCJn/dJhfePokNYgdQVjtYsfXfLJdcRIbbfrLs/O5IRbLsYOCfDaSYW5guAVVDOCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB150606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB150606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFgReAe8
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so28849805e9.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298305; x=1798903105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=BFgReAe8uYmXcVlXy02uzMSODQQOMXTRL0PfGry8+EzzMLgL43bYJrox+S3V/mJuYY
         dqNmX92xtDVfhXRAAzZbjXeLVVzFtNGC1HxLW6FVuFJelGmpNnxAAY3JwZw+k6QhEMrG
         QWpjLaTVpHB1x0VVdd0VP+bP8HsECxD9fHXi5djohrCyyHuPR+Yum9qTC5bwzzb9b+un
         BpfjficEHnsHo7WQfYbdGd+XmJpQlU/5l+LaXYVOdQyUTPaN8N6Og0yjDKJKDyNNt2uo
         4wmhX6z1rwvY85nIFgInIaqJBkiSz0enNU402U8yuypJUEPfz/oQJ3+3Ddf+vdLSpW7f
         gzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298305; x=1798903105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yceWTYATR9LdGJ6lfOdleQrVSP8gjFmdZv/Ri/Mp8DI=;
        b=kXeHsltC3aKRwTYsaMGkO53InjmvtmwwyjJ9/Pc9g+mr31qINyixS5U2b25EdK3L2/
         MJsZHcqdjxLcJOuoJjpavl+Fn8qTMQuvfUQx739/npNGP7OJZXmjHt5QayMr1zS5zd6P
         1TAQYO1HdTzi/GTvEmG8QUXxkryGJQS10tx7aJtEIxBw2WdyNWse/zSMB+i1PLc33XJa
         JoPFSkChMRkX01ub01fd9jUJw0tEmzQGNjbboyMZVIHatEykyO8lZSEL900nym9hIt2B
         idoPAnUMplFeUgbaUteGJdOdrgloqq+L5Gbwgdhu7JdOFni62+9g4ZnLDo4uSKbxT9sN
         VgJg==
X-Forwarded-Encrypted: i=1; AL+hErHZGA3lDcupZwiHzTiXyVQj+C9VoIFz8gAWUKQycG4uo/tULBd7wbF8FgLM479AwmxHOUtYkqzQmdzyBYLDcpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6bOMg9VqfL71I/Ei6wTmc6i2v4zz9g3B0BeutojGJJPZA36zV
	uWOaXdfrRQOC60iy+R1Ya+eYjinkhLKixfpYmhh0HOj4ZDkdJ6iImMv9
X-Gm-Gg: AZFdTZcUVqa4kWvg1lQUQGBKuukySM3tin6z0P6U+OV+rYxNcyd3r5nqMMcFqcpFfT0
	e+kKaaQX1M6kY9osCIoSQgBcoSL0nm/fxCDRdB70eI9FeTVxEew/Rq2DA8Uzu+QZAirULPUNdV0
	ZMpaslR74vZgb+vDt29L4z58y3gjTiMF6EbBZ5BkaX1EhzrbJY3d4Y59S9pff1KVwFStG0A8dWB
	QvkBB1RrpcTCzp8Fg6OWyRiPI6dvjZbBd5fpFkSe4xXYKDVecws8997ScymAnZyx6bO/w4MbfYs
	T4Fg4jYY0VPMnmYlJKPT8QMygh7DLaIjtPPUiCnSNOF8dpHxbFMLmePY6Xdd57NpFELqudNKRyI
	WGPirMqDwEHn7EObDt6hGI3KA5ZKSE/glBviyg408NQSFmEHeJxQQFoTuf2cewnOOecggXiaqBH
	HJUDnjqkx9kIMlbWb1qYYB5ViZ5DwqJSPa1Q5mFD7/h9gsCB8VHennFhE7fFKmGINNVB+CJOW8R
	xgH8b7kz6s4kY0GvcSAl055HhI5dxnvpz4JOKV5voEofL4uO0RRu1yN7DeaNqH+SNdYMQHP+k5y
	op2A5IkUpoxIDIj/Ca7vJEk3j0gbqd1n7JeNCQqpHl8QnRLvFh0kUCZK+hRPcy1DKq5MHoUjobL
	BDbG+6XbaZg4xXbCycWzK4MCM+e+pxzIn02Gc
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr257561875e9.17.1798298304918;
        Sat, 26 Dec 2026 07:18:24 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm516908445e9.15.2026.12.26.07.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:18:23 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: "T.J. Mercier" <tjmercier@google.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sumit Semwal <sumits@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Qiliang Yuan <odys.yuan@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 15:18:01 +0000
Message-ID: <20261226151801.371978-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226151801.371978-1-aaron.ilift@gmail.com>
References: <20261226151801.371978-1-aaron.ilift@gmail.com>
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

Ask for one retry of the first buffer, read to the end and check that the
next read() doesn't run the program again. Without the fix, the iterator
starts over from the first buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
 2 files changed, 29 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..f6f1acb1623c 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
 	} while (bpf_map_get_next_key(map_fd, key, key));
 }
 
+static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
+{
+	int iter_fd, runs;
+	char buf;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry));
+	if (!ASSERT_OK_FD(iter_fd, "iter_create"))
+		return;
+
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry");
+	ASSERT_EQ(errno, EAGAIN, "errno");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end");
+	runs = skel->bss->runs;
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
 	}
 	if (test__start_subtest("open_coded"))
 		subtest_dmabuf_iter_check_open_coded(skel, map_fd);
+	if (test__start_subtest("retry"))
+		subtest_dmabuf_iter_check_retry(skel);
 
 destroy:
 	destroy_test_buffers();
diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
index 9cbb7442646e..d4da81d52478 100644
--- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
@@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
 	return 0;
 }
 
+int runs;
+
+SEC("iter/dmabuf")
+int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
+{
+	/* Ask for one retry of the first buffer */
+	return runs++ == 0;
+}
+
 SEC("syscall")
 int iter_dmabuf_for_each(const void *ctx)
 {
-- 
2.53.0

