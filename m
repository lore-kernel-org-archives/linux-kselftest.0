Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864772;
	b=1efVbXkIJkWDfLK7LBzdMIGu8XLKnbQ7qMW7W529fJWCJQG3N+YriGsoULvSRs8IVlKV
	 YHeCuyz7lN2I3nb28mgwaXMh2UOvk5HyPcXLr8o1dSUJdGu+hGeSjv1on/rqUxzOKW3vA
	 IaeW0UzHzU+euXaFqiDoncu+ck3KtCxyZ3hwSoSRkQWAjaiyZi5lz8c0EROVmVOZHyCLC
	 kPG82yJTmzT0ruWujQRJHjnUZVjMH3xOUtJBdGCowtIstW9UkLSy44+ZTR21I+Edn4MHS
	 JpeUNBU5Fk8q/m6rRU9QjKOakBk6UKNIlfe8HfGRVj6b9Zwv/7rn73exaIsuJCXcWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
	b=3sgOq5ySgxBi1KX1MnSDFGWFlIZWB+3ypPnDQDtKQHqjWSfjoYczYWcGZGASDO03MDUe
	 8U7eCXM1ryS+qAbhfb5C8AU7vqnIUrQNBGV87SeBrqbmQTCJAeJGLRHh3eiaosjZdnA3W
	 5DPKg0pAIBFGLjKMhNmAOSmo1gv0t4s/nib54qzW+WFG4eRV+LjSfwoxJIz7WpNzXrTxK
	 +QhOdvOGUW4459XCb2j5A00Yl64ZPug7dnK3vhStOV6CviSy5Dbn/Gf7q8T34gpTLJBbn
	 QHayaY2CGvB38HriInzyrJhmbhJwMa+TlOSIzNYNk7L0mFOGMISL8sqVROZa2AZ5oRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED5C606A684
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 04:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED5C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UiR+XdQ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so466727eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 20:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798864771; x=1799469571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=0UiR+XdQ1uI9CxUGOLczF+8lU0EwVLa+FhmRxCb6d8LcsCmVFYtBSZdMbl0L6MxZnU
         CyPM3PhHxpZIZHNaVHSCDiKhU4N7C16/FA5XjV+ND+St3g8/Cf0JKb93NXINzk4YnkV5
         EKp6SHOC/oc7ZBEr4qzRC5GykBSclLpe1F91S2yOClAUfK4Tg5C/SI1RdC9hLkEomsx4
         N6ANkxcCyNAswSWcPfck69cOnn6VUyV9LdLiDIOJZjXfJqP0GbcUPymYmICOeVmBzkRo
         lTwICBMcHGp1kbnw1cGdb7iErsT0atJgLjjQpWTsHyVRNjsKeioTfuSSbqTUhDeOVlmc
         2iJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798864771; x=1799469571;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzwWjNGgr3etq85PVh7US7ZBJZKYDlymJcz4KSY2Bho=;
        b=z0nY+2CODJkQWg8zQGYPwrDCszHpjwak4abIXkmhl0dLzT1mI21rVU6BqSPkkVQbwU
         vHL+c0rZkKYSweuxUftsaP1h4PkTlyx8BilIuaAHmB7rPFNkL4NKnKlctu3UV5S3w91m
         PB/bFDaZWPqNgztn4R00adbTli5hz9pI5kh/Ji8npSk849ULvo2/JRgNRFX8sMOAEv3i
         WYfmA8qngzJzQu2F+0PcE33cZMFrWaITpSUt3+7S6UYCf6dIzQQeBUWNyP9tM0jcm7n7
         sM7YN+D0/5ReRqmiRNwLTiWmXLSDZs1KYUud56QtOK52f7Srjj9nNrom7qSu3giq9df4
         7+Wg==
X-Forwarded-Encrypted: i=1; AL+hErFFyv8ZvGN2VlzB8oHGS8Qg8ghVXvLU3o5ZhlluwHcRZa82PVungETOU8tpQawhYHuq67p4FkdR1f+L3tFR8wQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM7JMy4I5PhO7kcIjsJWxhWg6/hslDK8NO4Z8kKZ3353LbPcOS
	lahqCYNdeDn3QcJtGyAIXF9fAf3o7esM+wwAM95BCL/B2R6WgB1HTPMR
X-Gm-Gg: AZFdTZcYDZ214Cu2Ck9zryxxxaNzxUECan+lLLVsWyX9wlCWlbwX08AjtUdySeCxY/U
	YZn5PQjWt5U6RgfCFBfW8ETFK5L9QKZ7cT1vtuvwMew5tHinZlQlHcXKCktB1x6MhrV1SVA9Yuw
	4V+zIz5mZwyJB030ZZjidfPhadKOsfqldmiRRbVmfG6PhKuGBblr09wzFsK6GTeT/u8/SThzcdI
	4KLo3USLSx4fOtNq/McSW8A1Z9fsEJM8FSaLcTyZW0tEl0KzTC57jLmxITinGEQQU0ykOOVoAcp
	Vup+s0tQt3OZGAj/J3fWRfPvt9GDD9wHljkRut2vylmIwCSLdV43TTn9PZrh+k8oOC9Z1rjqW+W
	nKpYrPsch91MnnZgJ8GA+rQLzv2g73ICKYv3uyXUexm6iCmQDjsM1Mrb2SCEbrshE77ACtZSlRz
	NQwivrOa+/zc1pSD1FC3PGWyeuBnqp9Z8hToFXhQZH4IgryFzkDN2HQTH3t8bKfWzPtjEn7VgVZ
	KxbvMbwPjJ3FbPR5o4j768C5MfqnnV9OAnp7RzW6XEOe7qJO0WpII4m7oKkPicqgXhw7cGZmztL
	Gm453I+IDqtt2A8Ya4bLgtreB7u0T+oU9OE6NGPB55UWZVKkA/2uH/S+FfuuCjlPnrpyHl/FUlK
	EUM7C8Yf95TCLtKqkxLqkQZJure8=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr51390823eec.26.1798864771039;
        Fri, 01 Jan 2027 20:39:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm67648468eec.18.2027.01.01.20.39.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 20:39:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 0/2] bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
Date: Sat,  2 Jan 2027 12:39:16 +0800
Message-Id: <20270102043918.65126-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

This series restricts fallback buffer types accepted by
bpf_dynptr_slice() and bpf_dynptr_slice_rdwr() when the kfunc may
return the caller-supplied R3 buffer, and adds verifier selftests in
dynptr_fail.c.

Patch 1 validates R3 in check_dynptr_slice_buf() and documents the
restriction in the kfunc comments so buffers with independent
lifetimes or incompatible packet-invalidation tracking cannot be
returned through a dynptr slice whose verifier state does not track
them.  Please consider patch 1 for stable kernels.

Patch 2 adds 9 load-time verifier selftests (6 negative, 3 positive)
to tools/testing/selftests/bpf/progs/dynptr_fail.c.

Verified on bpf/bpf (204d9a62039b) with GCC 15.2.0 and Clang 21.1.8
W=1 builds (0 warnings), clang -Wall -Werror
-Wno-compare-distinct-pointer-types compilation of dynptr_fail.bpf.o,
and three before and three after isolated x86_64 QEMU KASAN runs
executing all 126 dynptr_fail subtests via test_loader.c (120/126
before, 126/126 after), plus a separate BPF_PROG_TEST_RUN check for
a paged non-linear skb slice.  Full test_progs and non-x86_64
architectures were not run.

Jingbo Fan (2):
  bpf: Restrict buffer types passed to bpf_dynptr_slice(_rdwr)()
  selftests/bpf: Test buffer types passed to bpf_dynptr_slice(_rdwr)()

 kernel/bpf/helpers.c                          |  10 +
 kernel/bpf/verifier.c                         |  70 +++++-
 .../testing/selftests/bpf/progs/dynptr_fail.c | 205 ++++++++++++++++++
 3 files changed, 274 insertions(+), 11 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

