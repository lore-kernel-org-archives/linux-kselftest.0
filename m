Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995612;
	b=L8f3TQb52MLoJImQX/R5OPqc4dpy1Mye/fN9efRvuOZKCwWj81YAZfeRlfhNu+Pb/9Hy
	 0uC9LUthCmeRKVJGkjNua/iqwi7X19Ej9Vv1EBd8BxmceUg/usBJQNmFRYUYcM5Q//gpa
	 wjz1egJdxk0Dl5g4untZPFfELqiqmxu892zC/zChBgA1Uij1Qn85IspAwsTQZSqn1ZrZ0
	 qRqAmpOI1zhxtlhesEMJR48UvWqbVAYxzOqDFF14r6vv9jOAaowATO8FS4BCVmVoRYyI7
	 cf0DOTGoZaYbjmOZFBhZnTTZNj0Kyf/+wH5mNre8+qvpp0JR1hh1LKDWrjHxJJ0K0YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995612;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a1NZcqqNT7KD10pgohv2Pe3JdCMplhO19H4k52CoeJg=;
	b=fm9v81fFWSmumf7x53VGzZCxP6QgJhp+OnpzP/lst0Vh+SPX46jyF4EwlTUlJu2TKQ3P
	 Q5CmpqZfeWCZx1Eh8CBbKX+iGsxd5pHSP/5P90x7OTHVAy8NVibEyw/38U+4JYNIWIjfI
	 OkeFiKc9FgiNwMGvdn8Bphao4XGcQ7vOHgIN0/Zv8RcKRZqWUimSmtmcRODSdMPNIQbdh
	 cQEBZaZlRBVAuIyp2I1OhPukw4LZUvrSgJRYK/NNTj2rKtPdGyaoyCGSx+cIisyctiLjg
	 SVsvYDzXIDd2ZKVE4DxjEMUqjgkRoD7HJVhY0v0tLUFVbxQ5pKLpd8h3fhv6DfeSXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AJZJ8z6U;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BBF606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BBF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AJZJ8z6U
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UosPBD59NvwgKkdN9/ZdDUwQBT4x5H9kEpd9rhypcx8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797995608; v=1; x=1798600408;
 b=AJZJ8z6Uk0eOwnr5jNM0KqKb1yeScXv1oJPtj0moiQLSUVa3ose4MZnuG/rjYxujoCnHMAGw
 3f4jUXKkPgs1+VtiaOG+t8Eykhrl6/RkdaaykJP4Rh6ksZ1FqOUPnLcMNkEc/jcVklka8v9oVON
 Atjz4PlU7UVtFRnZWS7iCSk0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a9975d9c0a3d62df;
	Wed, 23 Dec 2026 03:13:28 +0000
X-Mizu-Trace-ID: a9975d9c0a3d62df
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf] selftests/bpf: Stop the arena_htab inserts when the arena is full
Date: Tue, 22 Dec 2026 19:13:13 -0800
Message-ID: <20261223031313.3503536-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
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

arena_htab fails intermittently in BPF CI:

  test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95)

plain_c_arena_htab has the same loop and fails the same way.

Since commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its
own may_goto is up"), the kernel cancels a program when its may_goto
runs out of time, after about 256ms. Before, an expired may_goto only
ended its loop, and the program returned normally. A cancelled syscall
program returns -ECANCELED, the 4294967171 above.

The first loop of the program inserts 100,000 elements into an arena
of 100 pages. The arena is full after about 9,000 elements. The loop
ignores the failed inserts and runs the remaining 91,000 iterations,
about 10 times as many as the inserts that succeed.

Each of these iterations executes may_goto about 10 times: once in the
condition of the loop, and once for each of the about 9 entries that
list_for_each_entry() visits in the bucket before the allocation fails.
That is about 900,000 may_goto in total.

may_goto counts its trips. Every 65,535 trips it takes the slow path,
which reads the clock. The first read records the start time. Each
later read compares the time with the start time, and cancels the
program after about 256ms.

The 900,000 trips take the slow path more than 10 times. With
PROVE_LOCKING the program runs for about 140ms. On a loaded host it runs
for more than 256ms, and one of the later slow path calls cancels it.

Stop the first loop at the first failed insert. The program then takes
the slow path at most once, and that call only records the start time,
so the kernel cannot cancel the program.

The test checks keys 0, 4, 8 and 12. The program inserts them before
the arena is full. The second loop has 1,000 iterations and does not
change.

On x86_64 with PROVE_LOCKING and one busy loop per CPU, arena_htab
failed in 3 of 5 runs and plain_c_arena_htab failed in 1 of 5 runs. With
the fix, both passed in 5 of 5 runs, and each program ran for 2 to 18ms.
A kprobe on bpf_may_goto_slowpath() counted about 16 clock reads per run
of arena_htab before the fix, and 0 or 1 after it.

Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
---
 tools/testing/selftests/bpf/progs/arena_htab.c         | 5 +++--
 tools/testing/selftests/bpf/progs/plain_c_arena_htab.c | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/arena_htab.c b/tools/testing/selftests/bpf/progs/arena_htab.c
index 80cc14bb1c0f..5ea8f5825063 100644
--- a/tools/testing/selftests/bpf/progs/arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/arena_htab.c
@@ -34,9 +34,10 @@ int arena_htab_llvm(void *ctx)
 	cast_kern(htab);
 	htab_init(htab);
 
-	/* first run. No old elems in the table */
+	/* first run. No old elems in the table. Stop when the arena is full */
 	for (i = zero; i < 100000 && can_loop; i++) {
-		htab_update_elem(htab, i, i);
+		if (htab_update_elem(htab, i, i))
+			break;
 		arr[i] = i;
 	}
 
diff --git a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
index 7122815667e9..6390e474fbc7 100644
--- a/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
+++ b/tools/testing/selftests/bpf/progs/plain_c_arena_htab.c
@@ -201,9 +201,10 @@ int arena_htab_llvm(void *ctx)
 	cast_kern(htab);
 	htab_init(htab);
 
-	/* first run. No old elems in the table */
+	/* first run. No old elems in the table. Stop when the arena is full */
 	for (i = 0; i < 100000; i++) {
-		htab_update_elem(htab, i, i);
+		if (htab_update_elem(htab, i, i))
+			break;
 		arr[i] = i;
 	}
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.1-Meta

