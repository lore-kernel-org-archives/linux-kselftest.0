Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548038;
	b=ISe2beFasWz6ST4H8BR5V6ygcN14t6Sy8xtD40C/tSNbu7curzUnJk0lXFCEpU5Xt4Cc
	 YPUx9Om8e1Wl1kSCkon8YZl0p38XLZW85ERSiQPFdrk8CpM+szPBaMGa0sraPKI5zikTI
	 E3tl2jadWCDXoq4VwH1YuInTjUp1e4oAaaWKO2nYdE3PtGZFPxEKew8J02KitB4rC0C20
	 1kEYG/ufbvYOhvm3GnMebSbNkvBL+YI0jGe1UkKH37dmDnl/cKCK0JQEhiJ8VP/b1ndu6
	 L5aV2YEjFqw1iTxjeAXnAc/RJsxbRLzn0o77lALzjy+1iGerTbDODq2wzBKWieD5mVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548038;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jD5lZgETEAiN4INgGVJH74E3xlhlPrrxvFwZuXJ1kX8=;
	b=AsQupdb6u1vVKL8y3M3nwN/ybqHwUKOsNMXLIeJtgFv4yUPySpoY6lYtqikmNQqui/rt
	 nszc/+wBkYApEgh6vOH0MIASqRR7IH9PFDsABK/RzKhaA769tqPEwE60vBjfBe5EQLaVj
	 zhbo4cLgOGNWEZm1tADVIBA0Kxrh71/BQ1+WKTlVEC/Tr6qddPOugxbucVsC6JXh0qFmv
	 4RUGnXojdPEEjHBF61DEB8C54EQx1QdkXjHHcltE0R5bL6yU88WDrcZPouiFXACB6lLF4
	 xy6UihMVLAOv+qdle5wgp0pKuDkazgjC/3cOcpHzacLYw7e8USj6iIRQ/r4T+oL1lzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNWkcynO;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9568F606A323
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9568F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNWkcynO
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I4cwTmZYW3wGsNod+aBAYeJklVT/fhJqNanblnj98h8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797548035; v=1; x=1798152835;
 b=BNWkcynOwSEKfe2H20WQ03tvDtToi2Qsc7rGyHb2g3jW3LoQA/GA0U9J+Nza+xt1k2aua3i3
 KLt95Wp2ErLwtkF7ztQPKVzQl3JfcVHuwCM4cWmD13VLH5at6GaHVcTS9jCCxhTjs9P+HAcU8Tm
 W66TFuKsYLinaAgksIDjDRuM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id daceb9358e6687ed;
	Thu, 17 Dec 2026 22:53:55 +0000
X-Mizu-Trace-ID: daceb9358e6687ed
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hui Su <sh_def@163.com>,
	Amery Hung <ameryhung@gmail.com>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v3 3/4] selftests/bpf: Test cgroup struct_ops query without type_id
Date: Fri, 18 Dec 2026 06:51:03 +0800
Message-ID: <20261217225220.14115-4-jiayuan.chen@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217225220.14115-1-jiayuan.chen@linux.dev>
References: <20261217225220.14115-1-jiayuan.chen@linux.dev>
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

Check that a BPF_STRUCT_OPS query with no type_id returns the attached
bpf_tcp_ops maps.

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
 tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
index 6435ed1c2cf6d..f417ead9c231b 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops.c
@@ -234,6 +234,16 @@ static void test_query(int cgroup_fd, struct bpf_tcp_ops *skel)
 	ASSERT_EQ(map_ids[0], map1_id, "attached_map_ids[0]");
 	ASSERT_EQ(map_ids[1], map2_id, "attached_map_ids[1]");
 
+	/* query without type_id: expect all struct_ops types */
+	memset(map_ids, 0, sizeof(map_ids));
+	query_opts.type_id = 0;
+	query_opts.count = ARRAY_SIZE(map_ids);
+	ASSERT_OK(bpf_prog_query_opts(cgroup_fd, BPF_STRUCT_OPS, &query_opts),
+		  "query_all");
+	ASSERT_EQ(query_opts.count, 2, "query_all_count");
+	ASSERT_EQ(map_ids[0], map1_id, "all_map_ids[0]");
+	ASSERT_EQ(map_ids[1], map2_id, "all_map_ids[1]");
+
 done:
 	bpf_link__destroy(link2);
 	bpf_link__destroy(link1);
-- 
2.43.0

