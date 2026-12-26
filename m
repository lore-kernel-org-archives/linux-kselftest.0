Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295667;
	b=zgznaqAO/GVn5PMcQK8bH5dUG4xeTVgkeep/84smZwyjPCjjIgxZYjHb0QF5SkBxSjsp
	 HFF4AXxEs4ztOi8pendeF//1yeqkmnFvi2Nw7Qdo42OGcjQ+PqbKXiJXfKxWsnFNkSPji
	 7E2J05Szv2LF/k8gAe4dfVOr/Bvv+9aI9zmBeQZuZ7npCYaVs0TBp9tALN+opP3cXNWhF
	 nuedQLT6Fr9KCPFDQxI7WxW9yeWMEEfKbGCnU+jnBPqyiph2yndaW4nluuHWoQK5zC1pr
	 xeKHfC9QDb19J1jRR9FwWftT1HwR7XMJDW5B/Lb2rGTOsgL3jrFcXc/qDet/3zpOWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
	b=4PnUUh8Dd2A4iYmwt22YBxIVTrIzNRwfXaCOWEFq0m7mvvbYs08097LdvPpwb6owjN/E
	 ty7MoIaoRnkm6/aTOp/WtrIav80+g3G4ZbYsDcDVKTWNqOuHrG3sWqC59znH1EOtp4NJG
	 X5jZjtvHELSHTIlbGqYFivb9AYpdOQNm3KCpFy1ugcZONYDlwNL+MKUdpLnDEK8UF9vA8
	 SFhOhQ8VMiYNbZHwMDVkqW4jpvS6QHD5mazfHTm7RpXkpJsWjG7wr2CIzVRebH3jd/4tG
	 c6VMjrQrAzo7wqrIffi/YZ7ibEK8kg0RSTLjzp1ze5v1MUMmb1XZlHxAel280BFbsLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMZOfYq8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090B2606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 14:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMZOfYq8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso2375960f8f.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295665; x=1798900465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
        b=QMZOfYq82aWHR8AX9fXffEe+dhJ2zMmlWTW6g+KsjtElH6oSIqAdf+3HR7MgjNnwFZ
         DaQNfXZfamhAO307vdOBopjwt3+QjGVB38JbAoUZteJpdSmiAJweaKVcEAVXNrbFC8kw
         IDZI4zPwn/XT/ua3qDyNJpkSi17EkohVSJuc8TNGvKm//qIe4UHl/Mt9WUdFERA4yeSM
         u3EmsBXWNEKgScVOzkGSTmw1aajdoZMgb38/zmY2xWBp95ER/Is4S2RYG0nr3Bu6jlt5
         4PswdAkoMAPJqpUXuyAgoIl2HN0GXDujfQi9VSgjtJmIZPxT/njb6NsP+hU+i7HDNOnY
         9xOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295665; x=1798900465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CXlZtmwvj2giI8HEEd4F1dCbVEzUpcsaFOHlSSk1hM=;
        b=xoueppNe1UF45M0vW0NJks7c47h2Mo76XeM0xGSFMm2SU2UVk4F3+yt3vIUjrupytm
         HPqfM4H7wR13VTvFUosII0ZwNaqqOYssaueyO/o1JegV1SOMpw2t80t6uqzu/u9x89Mh
         z+KM9VLXPtjscC+dgXYAm2+joqVI8Q3sVIkqfgKKewdBm+blHdQUgCcmjWDzu7pWCgH7
         hLtMG8fjypfQ+Zy/zojo4jXtvEuuR8EFsqwJzSFq81xSGrDBFuUrogTqO8odcYYBi7XV
         csKXMNfcrxgxkPTy4c8LGLXJSmnINqWIXsWML1KiGOZua7EdPdL9Jl6cJ4lsIORynTyk
         MWQw==
X-Forwarded-Encrypted: i=1; AL+hErEQnTwhnGtNVcMmN0dbmDlNRwOIG2WgaPl/b/A4YpmZscsGEtMrJ1PAyWUils2FNNLeE8VOu17MQSH/r0XNpd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcfgIKaKrhvmmO/ES7q4dEyQ4LqNaOnhO3M5i+Q+RJ2rgYEEMP
	h5oKlc+FkcDzWxkCJjEC5mQOPp5gBcRLoAOR0YA47Glp305gnmej286u
X-Gm-Gg: AZFdTZeH79Nz/psIrbZJ567ehTOKnMcwtC4o5aXjmaAD/SZTf8Y8i0PtRVSlqvP2v5u
	/FbUeGcKSmx/Ef7wYYY+iGtGJMs8qADcvrf2zlopOAGYJyg8rzu6sgKxgHt1+TAWAxc4LpEaEr1
	zUKp7cdNF7bH2NS3KsrjgOpflcW067vemD4HZSST/ezHfzfWKV7AAeJUq+BUcPmAPY7iCEMgsQc
	EywQmKjtZhQdUxr6r5GRV/ZiwKeqBv38s3CgCXcw/UGPKs5szF1eE6eutV09CCu7EiZtPRFdj19
	Q9mBz/MkpkpZy2vtN0TYoR5vxQH7mq7XqMv43bxrNO37uVePyLeSVMlPtfdTFvS7xNTJAv4VKI0
	EI5t7sDxsFvcvf4+U+EqnIkbgkBpGjBUGKtO1fMDkirlgo/+pJLh35GwRJwfwhmi3a//bvVtN6l
	a/aJJ/4AwGRDYobnDv577iTS/mAKBeI9IkUipmjFzfGVFuH1bXC+QQm4CzxfT3xaEVk8UwbQ0/v
	uRbiNRN44jEUIO/Tqz73mZxgNIzsYqyWcs39nFPRZzzm4E3ByXtoBgJOexSiuSPQlPpX/wL0mds
	KzC37XW8L8suDDf5tuPCw8b+ghES3PpP3TYWW7x13XOjhi6q8FxZH5DnW73FKeqZyQAAfir30Ih
	YmrEL5J19pbQSSIw3R+lwqfIEMLNa86/WvO/3
X-Received: by 2002:a05:6000:2381:b0:4eb:ef33:8ff3 with SMTP id ffacd0b85a97d-4f005ffb7eemr23716390f8f.16.1798295665318;
        Sat, 26 Dec 2026 06:34:25 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:24 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 2/2] selftests/bpf: Test resuming the sockhash iterator inside a bucket
Date: Sat, 26 Dec 2026 14:33:41 +0000
Message-ID: <20261226143342.277184-3-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226143342.277184-1-aaron.ilift@gmail.com>
References: <20261226143342.277184-1-aaron.ilift@gmail.com>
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

Read one key per read() from a full sockhash, so that the iterator has to
resume at every element. The map has 64 keys in 64 buckets and a fixed hash
seed, so some buckets always hold several keys.

The first pass expects each key once. Without the fix, it never reaches the
end.

The second pass deletes the key just read and the key to resume from after
every read(). The other keys must still be returned.

Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 70 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_iter_sockmap.c    | 10 +++
 2 files changed, 80 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
index 1fef6ec2ba7a..4a88d283918b 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_basic.c
@@ -327,6 +327,74 @@ static void test_sockmap_copy(enum bpf_map_type map_type)
 	bpf_iter_sockmap__destroy(skel);
 }
 
+static void test_sockhash_iter_resume(void)
+{
+	DECLARE_LIBBPF_OPTS(bpf_iter_attach_opts, opts);
+	union bpf_iter_link_info linfo = {};
+	struct bpf_iter_sockmap *skel;
+	struct bpf_link *link = NULL;
+	__u32 i, key, order[64];
+	int map_fd, iter_fd = -1;
+	__s64 sock_fd = -1;
+
+	skel = bpf_iter_sockmap__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "bpf_iter_sockmap__open_and_load"))
+		return;
+
+	map_fd = bpf_map__fd(skel->maps.sockhash);
+	sock_fd = connected_socket_v4();
+	if (!ASSERT_OK_FD(sock_fd, "connected_socket_v4"))
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		if (!ASSERT_OK(bpf_map_update_elem(map_fd, &i, &sock_fd, BPF_NOEXIST),
+			       "map_update"))
+			goto out;
+	}
+
+	linfo.map.map_fd = map_fd;
+	opts.link_info = &linfo;
+	opts.link_info_len = sizeof(linfo);
+	link = bpf_program__attach_iter(skel->progs.dump_key, &opts);
+	if (!ASSERT_OK_PTR(link, "attach_iter"))
+		goto out;
+
+	iter_fd = bpf_iter_create(bpf_link__fd(link));
+	if (!ASSERT_OK_FD(iter_fd, "create_iter"))
+		goto out;
+
+	/* One key per read(), to stop at every elem of a bucket */
+	for (i = 0; i < ARRAY_SIZE(order); i++) {
+		if (!ASSERT_EQ(read(iter_fd, &order[i], sizeof(key)), sizeof(key), "read"))
+			goto out;
+	}
+	if (!ASSERT_EQ(read(iter_fd, &key, sizeof(key)), 0, "read at the end"))
+		goto out;
+
+	close(iter_fd);
+	iter_fd = bpf_iter_create(bpf_link__fd(link));
+	if (!ASSERT_OK_FD(iter_fd, "create_iter"))
+		goto out;
+
+	/* Delete the key just read and the key to resume from */
+	for (i = 0; i < ARRAY_SIZE(order); i += 2) {
+		if (!ASSERT_EQ(read(iter_fd, &key, sizeof(key)), sizeof(key), "read") ||
+		    !ASSERT_EQ(key, order[i], "key") ||
+		    !ASSERT_OK(bpf_map_delete_elem(map_fd, &order[i]), "delete read key") ||
+		    !ASSERT_OK(bpf_map_delete_elem(map_fd, &order[i + 1]), "delete next key"))
+			goto out;
+	}
+	ASSERT_EQ(read(iter_fd, &key, sizeof(key)), 0, "read at the end");
+
+out:
+	if (iter_fd >= 0)
+		close(iter_fd);
+	bpf_link__destroy(link);
+	if (sock_fd >= 0)
+		close(sock_fd);
+	bpf_iter_sockmap__destroy(skel);
+}
+
 static void test_sockmap_skb_verdict_attach(enum bpf_attach_type first,
 					    enum bpf_attach_type second)
 {
@@ -1380,6 +1448,8 @@ void test_sockmap_basic(void)
 		test_sockmap_copy(BPF_MAP_TYPE_SOCKMAP);
 	if (test__start_subtest("sockhash copy"))
 		test_sockmap_copy(BPF_MAP_TYPE_SOCKHASH);
+	if (test__start_subtest("sockhash iter resume"))
+		test_sockhash_iter_resume();
 	if (test__start_subtest("sockmap skb_verdict attach")) {
 		test_sockmap_skb_verdict_attach(BPF_SK_SKB_VERDICT,
 						BPF_SK_SKB_STREAM_VERDICT);
diff --git a/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c b/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
index 317fe49760cc..483cdebb58a5 100644
--- a/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
+++ b/tools/testing/selftests/bpf/progs/bpf_iter_sockmap.c
@@ -57,3 +57,13 @@ int copy(struct bpf_iter__sockmap *ctx)
 	ret = bpf_map_delete_elem(&dst, &tmp);
 	return ret && ret != -ENOENT;
 }
+
+SEC("iter/sockmap")
+int dump_key(struct bpf_iter__sockmap *ctx)
+{
+	__u32 *key = ctx->key;
+
+	if (key)
+		bpf_seq_write(ctx->meta->seq, key, sizeof(*key));
+	return 0;
+}
-- 
2.53.0

