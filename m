Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064212;
	b=e30SLtfojXYbsqVs3MpJG1n3zKj4NgNtdqjJBt2+LgNw/+CQbYV0ltaYHR1fjAHeKI8U
	 5tAmSt2FjYyEGOGe6jsoZ7hDBg2ZaLnUhP2ADMhkUCgptEzChPMIISfqMtvKY6k/dfW2X
	 dCwKTYXP6GPIzaE8SPfEicbvjF6covAp6qSUyCuOogRc/2HQiQO1w+GznKPkb2o/I1LX7
	 Ozv+Kyn4CWjnRwvBgc3QLQq+WNGQnP2KOyDmhlVQS7rqCGnp5OhQ1XGEShCRlaMjcbu/P
	 TelVCqj8jyGwUh1iJouy6A4K3aKlWQIXz8TTX8GfcldVw3Ug8BADbY8gI5sOEl8RR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064212;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FgwaOEzlGBI/c6NbeARY6NlV/iX9//SJqCJGR6zsUHY=;
	b=OejAJI77vHmNc7pF11HrrZ0F9wJ2o2Jj/5JG7XCVPbWD+DkuH0ygBew0eC7mbFEP7yV7
	 JEiI5Iy7U2qFZzVLkKcC9+C9yX+AUw4IHcEBsa1RI6nrh8xgc9ibkb41ysDuKem90BFS6
	 /PEPQ/stwV4Ry7yhUwraxVsa4bpGo1SWRXFmrHo4p1/I1zC/Sso/Kjb6RGLfH7H+Lo3RO
	 LbnuhWhkwnGm4C8Cf8u7TTLxxN2IvPVjO7t0XZFfSusVRh+gtVDrLgeZlESJ/0etLg5HX
	 tgQgMs+XM9SPZfsj02VDJ21pQko3NzetQBSpTcFHMYQBpuzncN5D7C+cj/euM3pWNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Aw1+ovS0;
	arc=none smtp.remote-ip=95.215.58.77
Received: from out-77.mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF142606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF142606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Aw1+ovS0
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NGwmZnuN8wuWkqLTeo0tFrIP0S1nkM4IkRlXj1biEK8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798064209; v=1; x=1798669009;
 b=Aw1+ovS0nEMDu6QLb9sDxpjUACpURvlpfplRDeqlxEN58FRcM52j6IpbqHYMghP+h+ZxShg/
 Pk9AJ5ooSp3ICw6n0uz7HjhoGpbN1XK0A+Tg6YJTKkyZK04gZESOQrnO7g58BKILah4tlJb/XK7
 QL9M87A45ZLSQonW5DqqxH54=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd613f4720cb5775;
	Wed, 23 Dec 2026 22:16:48 +0000
X-Mizu-Trace-ID: bd613f4720cb5775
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
	Puranjay Mohan <puranjay@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf v2 0/2] selftests/bpf: Fix arena_htab cancellation and a 64K page overflow
Date: Wed, 23 Dec 2026 14:16:33 -0800
Message-ID: <20261223221635.551202-1-vineet.gupta@linux.dev>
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

Patch 1 stops arena_htab and plain_c_arena_htab from being cancelled
by the may_goto time limit. Since commit 16a4ef70ff73 ("bpf: Cancel the
program when the time of its own may_goto is up"), they fail
intermittently in BPF CI with -ECANCELED on kernels with lock debugging.

Patch 2 is new. With 64K pages, an int overflow in verifier_arena_large
breaks the bpf_gcc build. It was found while testing patch 1 on arm64
with 64K pages.

Changes in v2:
- Patch 1: also stop the first loop after 15,000 inserts. With 64K pages
  the arena does not fill, so the v1 break did not limit the may_goto
  trips (Sashiko). With 4K pages the arena still fills before 15,000
  inserts, as in v1.
- Patch 1: the message says where the time goes and covers 64K pages,
  with results on arm64.
- Patch 2: new.

v1: https://lore.kernel.org/bpf/20261223031313.3503536-1-vineet.gupta@linux.dev/

Vineet Gupta (2):
  selftests/bpf: Stop the arena_htab inserts when the arena is full
  selftests/bpf: Avoid an int overflow in verifier_arena_large with 64K
    pages

 tools/testing/selftests/bpf/progs/arena_htab.c        | 11 ++++++++---
 .../testing/selftests/bpf/progs/plain_c_arena_htab.c  | 11 ++++++++---
 .../selftests/bpf/progs/verifier_arena_large.c        |  2 +-
 3 files changed, 17 insertions(+), 7 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.1-Meta

