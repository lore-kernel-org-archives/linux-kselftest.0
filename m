Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385326;
	b=i4CYhcRNJSDJSXhl6tlHF8huzg9RJS/X4xaTvpDFpf81BezncAPy6Ba91h//XPKwpY82
	 zWGeOCEfc7VW7rNmZJAPWOoqgEnddi7f8YlOBNf76BQj6wnkB17cvZpbU27q4NTKXBDZa
	 3OWI3rt7kro4nK3mh62zK/hyuO0KSPYW6IXjKhWTqhETmDfc90SowbJD6IhE9PF7NMbLx
	 1LQnFRfOyUTWkUzKcHH9MJhUfqDJ60Q/Ep4nroPpVQaGcCQs0RBi9U7Bi7GRSORdOmNWt
	 FKjyMSammmtRVGSmXlB1p3OYcBlW/xdb8e+FxiNY1je2JQNQUiT5iId+avTtrxAM/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385326;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
	b=Kn4fpV42bIIZYTDQoJ+HB8LIXbR7COV08RFV2c0XdvOPH9GFhbGPCNeTwdXY/8vJP91L
	 95adR1yDe5OMgt3bnNU/yC+VByN65LN5oHL9Kz6rbAkV2wwiezAeY8ACSmYGStA+ge5RI
	 t+4B4gGlDCeipaUDQgZC+BVTgwmKE6kS8HeQABd6TzFR91ZcoB2oEMqXHBmBvGmI3wpKq
	 MP1PTIZE70Lqu2AWb6nCrDVB0GveGW2fgS3xdEeOYjoanHUb9Ac3xq9bOSIDdgBEcZK3o
	 i/iQePfuLcyYDy7cDVNkE3vXtuwf7fFZqxkIZkOI95+Mll0R453oh8l2VlSGenTw+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1651606A33A
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1651606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e0e8bdd43so8948901cf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:42:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385321; x=1797990121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Bb5ukqEQWIRIRWAnGhATvE+kGOk6Ym1u4OgNvuVOLo=;
        b=emQcetXxGWIyCQY17aPNfwR48vBVi3LrF1TNIQ7mhH83Vl5W0e8N2x/nysr+lO+rN5
         1hEa7yhXjqdpqmMbmVg9s7Of5jRYUH6UQdNFwLdNHH2svP7VFf+5CgSh0Ou5K9WSFVW3
         WN4sfqf8MlQb+DCTKBcL87SsYQ/VvcyP6pllCzZH8PNGfNCW3M354ZsyAz/3WO9qatRG
         1Do3Rc2zBah9Ss8c9/d7qrY/4kdiuZ4fwgNZUFR0KzmMeVO2MAELadc9UWzEKEpcfis6
         rgePKAzvKzir/drNzWZmxO5I9LVcU56G+sWI+RnqwqsGwg0Kpe36d3WVi9tUxZ+X0jgI
         NfVg==
X-Gm-Message-State: AB4q+uHMa3medYrI7m3Sq2dEymNxL0R86mBAW8LtleiSC6VzDOwfOW8I
	66ngF4gupsYaPsum6T+JDiP725T7hEaBS4v+7gQNWmDgxRnzf6qg8Jzr
X-Gm-Gg: AZFdTZct0V89AKotgZ/+SeAmjuUIVnlm+eFmnYtNBSdxxzil6bV7dOQGRAu5f4Ki1Zw
	BjfvdI6PZJiDOCetIPS4xfJEJEamNmd8Y7s8LvKhQj7WY4ozPuc+OTPtUGiTkJZEiPJcV4Xxwf4
	aSveGF4mFcOWLdgC34VcNl3kgTjohvF+bktAmykJ9DzQ1XWjm7kdlkZrHXNIkgEkS6tzTN1nf8Q
	Gf2e6InSx7N+yeowwcNHJQeR8N4hYsHB+IzemyWgDPkw4O/Ra0MduIGIuUXLOokOq1qJ4hjyX7w
	AWWEIi1WRMPJdJ9IUJNtW6tLaW9MBoBPdHusgu60HPnN84cryIe5pjVHk28fIHYaJPbifegupza
	P+Q/0gwmmVDURf8Y1ihYnrW4DAZtM/LNVDIHluBikhFV+mFFeQ1kxxKtc7+1RBl6m3NNfIDjw27
	6tB3ICrHG2COmGGO4phRUJQLqkrFSI4UIa1K7cL8XZuvZEDTaacIAiDeVX6h89FKcUd/e34KT/Q
	Z7QjtsbaP12gxt0KtQALKbidI0zWzpbFtTNVEu/LkBONxinZ0uAwJqlDVZfsAuweS0kuTv6Hkym
	EXU5uiqbDm+zIkjYoyF2qS4YM10I1LK5Y/78fX0GfOenN7bzCAzlajW4KCg71T9aaWNUG+93z40
	iynWyizIovHhLZoIcunbsHGSdtmJcZO2h7iTKUXT4p1ZVYQVf/RzvuGp8FUXjKFIp1AbdtpyhID
	GV5RN8IEiK29cCOM+SuTk=
X-Received: by 2002:a05:622a:7d8c:b0:560:248a:552b with SMTP id d75a77b69052e-5603da88991mr22398771cf.8.1797385320560;
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm8101641cf.10.2026.12.15.17.41.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:42:00 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:11 -0500
Subject: [PATCH bpf-next v4 4/5] selftests/bpf: Test bounded ringbuf
 wakeups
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
Message-Id: <20261215-bpf-ringbuf-fixes-v4-4-4cf8b13d31ed@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3576; i=tamird@kernel.org;
 h=from:subject:message-id; bh=VAT4U6ZKlXoDSZHYqnieC9kJWWP0s9kNg67wDXwa1VE=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKbwKcDuw9Y13G9GDKPG2Fg1WtB10czT2lT73ylPty5
 HnF512nOiayMIhxMViKKbIkih7am556e49s5rvjMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOgY4xAxenAEy17iJGhjts3RYbZNjLLRdZXMxezqT1IDOGL11V9fmpmX+OMV+onc7w30vs3PR
 HZozCnHNnTynSWFeQ9dO1ikVo85RvjP9mpS2ayQoA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

Exercise edge-triggered readiness with a concurrent producer. Consume
one record per call and drain until no records remain before waiting
again, so the test covers the wakeup handshake across bounded returns.

Without StoreLoad ordering, the consumer can miss a producer update
while the producer misses the consumer update and skips notification.
The test detects the resulting timeout while the producer drops records
from a full ring.

Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/testing/selftests/bpf/prog_tests/ringbuf.c | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ringbuf.c b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
index 18c49f506c53..2d5f03674df8 100644
--- a/tools/testing/selftests/bpf/prog_tests/ringbuf.c
+++ b/tools/testing/selftests/bpf/prog_tests/ringbuf.c
@@ -574,6 +574,88 @@ static void ringbuf_null_cb_subtest(void)
 	}
 }
 
+#define N_WAKEUP_SAMPLES 20000
+
+struct wakeup_ctx {
+	bool stop;
+};
+
+static void *wakeup_producer(void *arg)
+{
+	struct wakeup_ctx *ctx = arg;
+
+	while (!__atomic_load_n(&ctx->stop, __ATOMIC_RELAXED))
+		syscall(__NR_getpgid);
+	return NULL;
+}
+
+static void ringbuf_wakeup_subtest(void)
+{
+	int err;
+	struct test_ringbuf_n_lskel *skel_n
+		__attribute__((cleanup(cleanup_test_ringbuf_n_lskel))) =
+			test_ringbuf_n_lskel__open();
+	if (!ASSERT_OK_PTR(skel_n, "test_ringbuf_n_lskel__open"))
+		return;
+
+	skel_n->maps.ringbuf.max_entries = getpagesize();
+	skel_n->bss->pid = getpid();
+	skel_n->bss->value = SAMPLE_VALUE;
+
+	err = test_ringbuf_n_lskel__load(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__load"))
+		return;
+
+	err = test_ringbuf_n_lskel__attach(skel_n);
+	if (!ASSERT_OK(err, "test_ringbuf_n_lskel__attach"))
+		return;
+
+	struct ring_buffer *ringbuf
+		__attribute__((cleanup(cleanup_ring_buffer))) =
+			ring_buffer__new(skel_n->maps.ringbuf.map_fd,
+					 process_noop_sample, NULL, NULL);
+	if (!ASSERT_OK_PTR(ringbuf, "ring_buffer__new"))
+		return;
+
+	struct epoll_event event = {
+		.events = EPOLLIN | EPOLLET,
+	};
+	int epoll_fd __attribute__((cleanup(cleanup_fd))) =
+		epoll_create1(EPOLL_CLOEXEC);
+	if (!ASSERT_OK_FD(epoll_fd, "epoll_create1"))
+		return;
+
+	err = epoll_ctl(epoll_fd, EPOLL_CTL_ADD, skel_n->maps.ringbuf.map_fd,
+			&event);
+	if (!ASSERT_OK(err, "epoll_ctl"))
+		return;
+
+	pthread_t producer;
+	struct wakeup_ctx ctx = {};
+
+	err = pthread_create(&producer, NULL, wakeup_producer, &ctx);
+	if (!ASSERT_OK(err, "pthread_create"))
+		return;
+	struct thread_guard producer_guard
+		__attribute__((cleanup(cleanup_thread))) = {
+			.thread = producer,
+			.stop = &ctx.stop,
+			.joined = false,
+		};
+
+	int total = 0;
+
+	while (total < N_WAKEUP_SAMPLES) {
+		err = epoll_wait(epoll_fd, &event, 1, 1000);
+		if (!ASSERT_EQ(err, 1, "epoll_wait"))
+			return;
+		while ((err = ring_buffer__consume_n(ringbuf, 1)) > 0)
+			total += err;
+		if (!ASSERT_OK(err, "ring_buffer__consume_n"))
+			return;
+	}
+}
+
 static void ringbuf_n_subtest(void)
 {
 	struct test_ringbuf_n_lskel *skel_n
@@ -783,6 +865,8 @@ void test_ringbuf(void)
 		ringbuf_n_subtest();
 	if (test__start_subtest("ringbuf_null_cb"))
 		ringbuf_null_cb_subtest();
+	if (test__start_subtest("ringbuf_wakeup"))
+		ringbuf_wakeup_subtest();
 	if (test__start_subtest("ringbuf_map_key"))
 		ringbuf_map_key_subtest();
 	if (test__start_subtest("ringbuf_write"))

-- 
2.56.1

