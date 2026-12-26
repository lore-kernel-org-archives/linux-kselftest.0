Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312768;
	b=s1TJlirHkUzYkxgBCemglUqWvjtokdBOdUM1oHNjovuOmmDkd2+ZLn7nrE5ieVR+80Xn
	 pBSeFwtFuY/wdb+NmxZmOW0xccNHqxqVRAHMIEPRzgl8GMI3jiMaOovngLQYLHQI08K8G
	 vaOAfKUdZxJGXVk7wWclio5VQVYipGbLoRX5ive4U0ppn85yBQfovNlgQx7wvSHvMuW1C
	 f5vUGdJCV8jVPRhepjSCpgd44+mdP/HEISsJrwynYLSXrItw4qrcmoVrV6epuxIL9Cdfw
	 CLyaRvei9h1K7ayT/ubqAMdXefK+kEy3E6SwFN20ydbRRC9sBvgMy6gQ9rcoA7MAKPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
	b=oTxPC7iIf1NBhWJTd9OdbwVuN+p9zGei+RrhTKBinFzBI/rkuJqKu5zM6BFLBTCsWU22
	 y5UyDLM8yCGse4FXikQZppMz0vEhsf1nBuGwVxRtg6tsBlMONQtJwzRqKEMrUDv1xhMao
	 qBRepys2H6bXYu8w/8C8mFhpxJVY4H29cXd37fid5P4HqkwXsofIhCiu4KO06CsvxKpCa
	 KgPob8xlRc9A6sZfD6crxF2m3qSAAXaFJJjbIUeoYk1M/Eh+uomUjgu/UKAUE4QudZwol
	 CVLTX9E66i325HKXMBwebsMeSFuCn8ELC7v0UBqVn6awYxQDsPyhO6CqbGhCRUTHyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CE2606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CE2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wlGNOEJd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2699655f8f.3
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312766; x=1798917566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=wlGNOEJdGvF43q2ejiMdefsDePC6H3s+ZgOJkCZYuYFGxZkt2DjxWUDUm8Rliu1ukG
         dQZFVedK8i9cADsqLQ/cg2UZFcQWlczHDkenGdK+eaqSMfJVGeyPWtcIddkDrHG0MXB3
         a0Wc02L+ogdHyaec1g6L/TpQ2cUNMUUnIs8Go3J6yByQcqr4AZGxgBjlzszQrz1VNCNF
         STf1ev6+NvB0sVSuRkqKJhkeLasmJnlicGgTG4CDCNmoHQXeJEEUu8/TFuMetpKCboTN
         sSMo1vzLxxfvkS4/8pVbt5FGcg2IjQtn1QfP+TiwlMw0uiGnkghdDFn1+R3EXL0Iy/Uj
         Imcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312766; x=1798917566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swDOW1kNwRWCGqF+fjz8HVQxk/+Ih7dhq7DXFAtGzEQ=;
        b=j0gvZjUigk8Gpwk/kqozVkxczl7SKH85xaNi/cIPh2EYtQvx//Sm4j5tq+UKLGHGOa
         yqY3EToSPkmoyBvDbsHM+kF+j0zv/u6JuZqivGxI4vKksPr2SY6Vm3pgtfCM1/t/oNaw
         O24V6fvAPlK/Z+lFrHPf2O54/V52NFg09fkeP8DLkbJMSU4hR1dhDrmJlGp19cMcRtgs
         C9s/M0ahK5NHRy0w9TsjgLidsm/GCLO94d3VN6Dxg+7nBgGBpFZ/Pd6g4Nw2W9jtk6la
         bWOO9pBXvjBlQnHeUnr4zjKp+6XB6KUlXPO3uLhgwn4P8QiBSVE3N8m9kXIaHJ6ZKv/T
         AEjw==
X-Forwarded-Encrypted: i=1; AL+hErECtqz3VqCH8pbOzXtX3DwHdnrfBaaZ1KAeyT8t9BBs1OrGjIiHZf7tFsDzlKuXdnhpbQOQTBKmlwgu+9Byb1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaANGtGvV4XR362bGQOSawsTSBatogj+01oBhXioM+q7SbU3hz
	nQF8neZv9Xfe04W9VE1mNiL5cMcvSBpEusWnTruMiZ/ePPdOBS2klWVh
X-Gm-Gg: AZFdTZcFOqpjA10V2Kd+4KSDVaJAafSfd9L6956Sf2pAFrQj7PapCJZqd0gAemLrVr/
	v3RF8b7dFFXfb8nV8cDSEDI52MxQ/da7+q7RRloImyngLcTcmMVHGByJDwcyBrXj4VKuYIEtXLR
	kC/NyER+SESPP/EWC1coKQu4vyBz37thlPGQpF5yNqM3FXvZLExYyOMz+CbeeTuQVxEMike7j1S
	+9DI80A3OOBWqS5pMSzXNFYsU9tu0A9bC/9otG+krZQ4Z8sGFTFm/5GwlKhCQS1fGEPgae07+E8
	DnoUKkMBnx1GSvKGzGI4bP8kQCyG/BQICeWdMIbuKgmJnE8I72uELo0VZJtf1itA8k9Oh01V7r+
	uSI9j8uX+Ud/ICocawlvWkvRg+yUQDGLROTSakkBGmTYZOFbMr6L7XDJ/6rohRoW2G9j62f8YQS
	a+3ISc3Csr2JTz+/ZcPnbvUf5RQtLKTX0HeEG+BfGmPYSDXch6C3WW4z9NKATFhvsNE/Ttdx0M/
	zMv8tuqD+gx8JcDJV9BuTXfr7yB+ukXaFzabwl9ctlcx4p4sv9TcLih67nBZ6gRhcBxcP3Z03Ep
	cbKslCA1aMpCLmAQmp4HMejS4ri7dGyv7Dsvnq505ecUvOWZkjyJYLht2J8xTS2z1E3opKp3QZV
	G7DOw9zpOJtvyboRojMfUe1GRQJMXhggTwMI=
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr198516745e9.1.1798312766431;
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
Received: from al ([2a00:23ee:21a0:712:7c93:4d67:a40c:a0df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm42087355f8f.6.2026.12.26.11.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:19:26 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
Date: Sat, 26 Dec 2026 19:19:06 +0000
Message-ID: <20261226191906.37326-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226191906.37326-1-aaron.ilift@gmail.com>
References: <20261226191906.37326-1-aaron.ilift@gmail.com>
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
program ran for all test buffers. Then check that the next read() doesn't
run it again. Without the fix, the iterator starts over from the first
buffer:

  subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
      runs after the end: actual 5 != expected 3
  #135/5   dmabuf_iter/retry:FAIL

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/dmabuf_iter.c    | 23 +++++++++++++++++++
 .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 ++++++++
 2 files changed, 32 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
index 1a5dc1adae73..0b552f6ef599 100644
--- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
+++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
@@ -105,6 +105,8 @@ static int create_sys_heap_dmabuf(size_t bytes)
 	return -1;
 }
 
+#define NUM_TEST_BUFFERS 2
+
 static int create_test_buffers(void)
 {
 	udmabuf = create_udmabuf();
@@ -265,6 +267,25 @@ static void subtest_dmabuf_iter_check_open_coded(struct dmabuf_iter *skel, int m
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
+	ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs");
+	ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the end");
+	ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
+	close(iter_fd);
+}
+
 void test_dmabuf_iter(void)
 {
 	struct dmabuf_iter *skel = NULL;
@@ -315,6 +336,8 @@ void test_dmabuf_iter(void)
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

